"""
Blender bpy: QA tu dong cho 3D game asset (headless hoac qua Blender MCP).

Kiem tra: poly budget, so material, kich thuoc texture, UV, normal/manifold,
dinh roi, transform chua apply, origin dat san, ten file/thu muc, collider `-col`.

Cach chay headless:
  blender --background --python validate_asset.py -- --input model.glb --max-tris 3000 --json report.json
  blender --background scene.blend --python validate_asset.py -- --max-tris 12000

Cach chay trong Blender MCP (execute_blender_code):
  import sys; sys.path.insert(0, r"<PROJECT>/tools/blender")
  from validate_asset import validate_asset
  validate_asset(max_tris=3000)

Exit code: 0 = PASS/WARN, 1 = FAIL (vuot budget), 2 = loi chay.
"""

import json
import os
import sys

try:
    import bpy
    import bmesh
    from mathutils import Vector
except ImportError as exc:  # cho phep import file nay ngoai Blender de doc/kiem tra
    bpy = None
    bmesh = None
    Vector = None
    _IMPORT_ERROR = exc
else:
    _IMPORT_ERROR = None


DEFAULT_LIMITS = {
    "max_tris": 12000,
    "max_materials": 4,
    "max_texture": 2048,
    "max_bones": 80,
    "height_m": None,
    "height_tolerance": 0.15,
    "origin_tolerance": 0.02,
    "max_loose_verts": 0,
    "max_non_manifold_ratio": 0.02,
    "require_uv": True,
    "require_collider": False,
}

SEVERITY_ORDER = {"SEVERE": 0, "MAJOR": 1, "MINOR": 2}


def _issue(code, severity, message, obj=None):
    return {"code": code, "severity": severity, "message": message, "object": obj}


def _mesh_objects(exclude_collision=True):
    objs = []
    for obj in bpy.context.scene.objects:
        if obj.type != "MESH":
            continue
        if exclude_collision and obj.name.lower().endswith("-col"):
            continue
        objs.append(obj)
    return objs


def _world_dimensions(obj):
    corners = [obj.matrix_world @ Vector(c) for c in obj.bound_box]
    mins = Vector((min(c.x for c in corners), min(c.y for c in corners), min(c.z for c in corners)))
    maxs = Vector((max(c.x for c in corners), max(c.y for c in corners), max(c.z for c in corners)))
    return mins, maxs, (maxs - mins)


def _texture_sizes(obj):
    sizes = []
    for slot in obj.material_slots:
        mat = slot.material
        if not mat or not mat.use_nodes:
            continue
        for node in mat.node_tree.nodes:
            if node.type != "TEX_IMAGE" or not node.image:
                continue
            w, h = node.image.size[0], node.image.size[1]
            if w and h:
                sizes.append((node.image.name, w, h))
    return sizes


def _bmesh_stats(obj):
    bm = bmesh.new()
    try:
        bm.from_mesh(obj.data)
        bm.verts.ensure_lookup_table()
        bm.edges.ensure_lookup_table()
        bm.faces.ensure_lookup_table()
        loose_verts = sum(1 for v in bm.verts if not v.link_edges)
        degenerate = sum(1 for f in bm.faces if f.calc_area() < 1e-9)

        # glTF/OBJ import thuong tach dinh theo normal/UV seam -> moi canh trong nhu
        # "non-manifold". Merge theo vi tri (chi trong ban sao bmesh) de danh gia dung
        # chat luong hinh hoc, khong sua mesh goc.
        bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=1e-5)
        bm.verts.ensure_lookup_table()
        bm.edges.ensure_lookup_table()
        bm.faces.ensure_lookup_table()

        non_manifold = sum(1 for e in bm.edges if not e.is_manifold)
        ngons = sum(1 for f in bm.faces if len(f.verts) > 4)
        return {
            "non_manifold_edges": non_manifold,
            "loose_verts": loose_verts,
            "degenerate_faces": degenerate,
            "ngons": ngons,
            "edges": len(bm.edges),
        }
    finally:
        bm.free()


def _tri_count(obj):
    mesh = obj.data
    mesh.calc_loop_triangles()
    return len(mesh.loop_triangles)


def validate_asset(**overrides):
    """Tra ve dict report. Khong raise khi asset loi; raise chi khi thieu Blender context."""
    if bpy is None:
        raise RuntimeError(f"Can chay trong Blender: {_IMPORT_ERROR}")

    limits = dict(DEFAULT_LIMITS)
    limits.update(overrides)

    # dam bao matrix_world/bound_box phan anh scale/rotation vua set (khong can mo GUI)
    bpy.context.view_layer.update()

    report = {
        "asset": bpy.data.filepath or "(unsaved)",
        "limits": limits,
        "objects": [],
        "issues": [],
        "totals": {},
    }

    mesh_objs = _mesh_objects(exclude_collision=True)
    colliders = [o for o in bpy.context.scene.objects if o.type == "MESH" and o.name.lower().endswith("-col")]

    if not mesh_objs:
        report["issues"].append(_issue("NO_MESH", "SEVERE", "Khong co mesh nao trong scene"))
        return _finalize(report)

    total_tris = 0
    total_materials = set()
    max_tex = 0

    for obj in mesh_objs:
        tris = _tri_count(obj)
        total_tris += tris
        stats = _bmesh_stats(obj)
        mins, maxs, dims = _world_dimensions(obj)
        textures = _texture_sizes(obj)
        for _, w, h in textures:
            max_tex = max(max_tex, w, h)
        for slot in obj.material_slots:
            if slot.material:
                total_materials.add(slot.material.name)

        entry = {
            "name": obj.name,
            "type": obj.type,
            "verts": len(obj.data.vertices),
            "tris": tris,
            "materials": [s.material.name for s in obj.material_slots if s.material],
            "uv_layers": [uv.name for uv in obj.data.uv_layers],
            "dimensions_m": [round(d, 3) for d in dims],
            "min_z": round(mins.z, 4),
            "scale": [round(s, 4) for s in obj.scale],
            "rotation": [round(r, 4) for r in obj.rotation_euler],
            "armatures": len(obj.vertex_groups),
            "textures": [{"name": n, "width": w, "height": h} for n, w, h in textures],
            "stats": stats,
        }
        report["objects"].append(entry)

        name = obj.name

        # --- poly budget (chia theo tung object, tong kiem tra o duoi)
        if tris > limits["max_tris"]:
            report["issues"].append(_issue(
                "TRIS_OVER", "MAJOR",
                f"{tris} tris > budget {limits['max_tris']}", name))

        # --- material
        if not entry["materials"]:
            report["issues"].append(_issue(
                "NO_MATERIAL", "MINOR", "Mesh khong co material; trong engine se hien mau xam mac dinh", name))
        elif len(entry["materials"]) > limits["max_materials"]:
            report["issues"].append(_issue(
                "MATERIALS_OVER", "MINOR",
                f"{len(entry['materials'])} material > {limits['max_materials']} (moi material = 1 draw call)", name))

        # --- texture
        for tex in entry["textures"]:
            if max(tex["width"], tex["height"]) > limits["max_texture"]:
                report["issues"].append(_issue(
                    "TEXTURE_OVER", "MINOR",
                    f"texture {tex['name']} {tex['width']}x{tex['height']} > {limits['max_texture']}", name))

        # --- UV
        if limits["require_uv"] and not entry["uv_layers"]:
            report["issues"].append(_issue("NO_UV", "MAJOR", "Thieu UV layer", name))

        # --- geometry sach
        if stats["loose_verts"] > limits["max_loose_verts"]:
            report["issues"].append(_issue(
                "LOOSE_VERTS", "MINOR", f"{stats['loose_verts']} dinh roi", name))
        if stats["degenerate_faces"] > 0:
            report["issues"].append(_issue(
                "DEGENERATE_FACES", "MINOR", f"{stats['degenerate_faces']} mat dien tich ~0", name))
        if stats["edges"] > 0:
            ratio = stats["non_manifold_edges"] / stats["edges"]
            severity = "MAJOR" if ratio > limits["max_non_manifold_ratio"] else "MINOR"
            if stats["non_manifold_edges"] > 0:
                report["issues"].append(_issue(
                    "NON_MANIFOLD", severity,
                    f"{stats['non_manifold_edges']} canh non-manifold ({ratio:.1%}); co the ho mesh hoac mat thung", name))

        # --- transform
        if any(abs(s - 1.0) > 1e-4 for s in obj.scale):
            report["issues"].append(_issue(
                "SCALE_NOT_APPLIED", "MAJOR",
                f"scale chua apply: {entry['scale']} (Apply All Transforms)", name))
        if any(abs(r) > 1e-4 for r in obj.rotation_euler):
            report["issues"].append(_issue(
                "ROTATION_NOT_APPLIED", "MINOR",
                f"rotation chua apply: {entry['rotation']}", name))

        # --- origin / dat san
        if abs(mins.z) > limits["origin_tolerance"]:
            severity = "MINOR" if mins.z > 0 else "MAJOR"
            report["issues"].append(_issue(
                "ORIGIN_NOT_ON_FLOOR", severity,
                f"day mesh z={mins.z:.3f} (nen dat ~0 de khong lo lung/xuyen san)", name))

        # --- chieu cao so voi chuan
        if limits["height_m"]:
            height = dims.z
            target = limits["height_m"]
            tol = limits["height_tolerance"]
            if abs(height - target) > target * tol:
                report["issues"].append(_issue(
                    "HEIGHT_MISMATCH", "MAJOR",
                    f"cao {height:.2f}m, chuan {target}m (+-{tol:.0%})", name))

        # --- rig
        if entry["armatures"] > limits["max_bones"]:
            report["issues"].append(_issue(
                "BONES_OVER", "MINOR",
                f"{entry['armatures']} vertex group/bone > {limits['max_bones']}", name))

    # --- collider
    if limits["require_collider"] and not colliders:
        report["issues"].append(_issue(
            "NO_COLLIDER", "MAJOR",
            "Khong co mesh ten hau to '-col'; dung mesh chi tiet lam collider se rat nang"))

    for col in colliders:
        col_tris = _tri_count(col)
        if col_tris > 64:
            report["issues"].append(_issue(
                "COLLIDER_TOO_DETAILED", "MINOR",
                f"collider '{col.name}' co {col_tris} tris; nen la box/convex hull < 64 tris", col.name))

    report["totals"] = {
        "objects": len(mesh_objs),
        "colliders": len(colliders),
        "tris": total_tris,
        "materials": len(total_materials),
        "max_texture": max_tex,
    }

    # tong tris ca scene cung khong duoc vuot budget (asset thuong 1-3 object)
    if total_tris > limits["max_tris"] * 2 and len(mesh_objs) > 1:
        report["issues"].append(_issue(
            "SCENE_TRIS_OVER", "MAJOR",
            f"tong scene {total_tris} tris > 2x budget {limits['max_tris']}"))

    return _finalize(report)


def _finalize(report):
    issues = report.get("issues", [])
    severe = [i for i in issues if i["severity"] == "SEVERE"]
    major = [i for i in issues if i["severity"] == "MAJOR"]
    minor = [i for i in issues if i["severity"] == "MINOR"]
    report["verdict"] = "FAIL" if (severe or major) else ("WARN" if minor else "PASS")
    report["counts"] = {"SEVERE": len(severe), "MAJOR": len(major), "MINOR": len(minor)}
    return report


def format_markdown(report):
    lines = []
    asset = os.path.basename(report["asset"]) or report["asset"]
    lines.append(f"# Asset QA — {asset}")
    lines.append("")
    lines.append(f"**Ket qua: {report['verdict']}** "
                 f"(severe {report['counts']['SEVERE']}, major {report['counts']['MAJOR']}, minor {report['counts']['MINOR']})")
    lines.append("")
    t = report.get("totals", {})
    lines.append(f"- Object: {t.get('objects', 0)} (+{t.get('colliders', 0)} collider)")
    lines.append(f"- Tris: {t.get('tris', 0)} / budget {report['limits']['max_tris']}")
    lines.append(f"- Material: {t.get('materials', 0)} / {report['limits']['max_materials']}")
    lines.append(f"- Texture lon nhat: {t.get('max_texture', 0)}px / {report['limits']['max_texture']}px")
    lines.append("")

    if report.get("objects"):
        lines.append("| Object | Tris | Verts | Mat | UV | Cao (m) | Min Z |")
        lines.append("| :--- | ---: | ---: | ---: | :--- | ---: | ---: |")
        for o in report["objects"]:
            uv = "co" if o["uv_layers"] else "**thieu**"
            lines.append(f"| {o['name']} | {o['tris']} | {o['verts']} | {len(o['materials'])} | "
                         f"{uv} | {o['dimensions_m'][2]} | {o['min_z']} |")
        lines.append("")

    if report.get("issues"):
        lines.append("## Van de")
        for issue in sorted(report["issues"], key=lambda i: SEVERITY_ORDER.get(i["severity"], 9)):
            obj = f" `{issue['object']}`" if issue.get("object") else ""
            lines.append(f"- **{issue['severity']} / {issue['code']}**{obj}: {issue['message']}")
    else:
        lines.append("Khong phat hien van de.")
    lines.append("")
    return "\n".join(lines)


def _import_asset(path):
    """Import asset tu nhieu dinh dang de validate ma khong can mo GUI."""
    if not os.path.exists(path):
        raise FileNotFoundError(path)
    ext = os.path.splitext(path)[1].lower()
    bpy.ops.wm.read_factory_settings(use_empty=True)
    if ext in (".glb", ".gltf"):
        bpy.ops.import_scene.gltf(filepath=path)
    elif ext == ".fbx":
        bpy.ops.import_scene.fbx(filepath=path)
    elif ext == ".obj":
        if hasattr(bpy.ops.wm, "obj_import"):
            bpy.ops.wm.obj_import(filepath=path)
        else:
            bpy.ops.import_scene.obj(filepath=path)
    elif ext == ".blend":
        bpy.ops.wm.open_mainfile(filepath=path)
    else:
        raise ValueError(f"Dinh dang chua ho tro: {ext}")
    return ext


def _parse_args(argv):
    """Doc tham so sau dau '--' cua Blender CLI."""
    args = argv[argv.index("--") + 1:] if "--" in argv else []
    opts = {}
    i = 0
    while i < len(args):
        key = args[i]
        if not key.startswith("--"):
            i += 1
            continue
        key = key[2:].replace("-", "_")
        if key in ("json", "md", "input"):
            opts[key] = args[i + 1]
            i += 2
        elif key in ("require_uv", "require_collider"):
            opts[key] = True
            i += 1
        elif key == "no_require_uv":
            opts["require_uv"] = False
            i += 1
        elif key in ("height", "max_texture", "max_tris", "max_materials", "max_bones"):
            opts[{"height": "height_m"}.get(key, key)] = float(args[i + 1]) if key == "height" else int(args[i + 1])
            i += 2
        elif key == "strict":
            opts["_strict"] = True
            i += 1
        else:
            i += 1
    return opts


def main():
    if bpy is None:
        print(f"[ERR] Phai chay bang Blender: {_IMPORT_ERROR}")
        return 2

    opts = _parse_args(sys.argv)
    strict = opts.pop("_strict", False)
    json_path = opts.pop("json", None)
    md_path = opts.pop("md", None)
    input_path = opts.pop("input", None)

    if input_path:
        try:
            _import_asset(input_path)
        except Exception as exc:
            print(f"[ERR] Khong import duoc {input_path}: {exc}")
            return 2

    report = validate_asset(**opts)
    markdown = format_markdown(report)

    print("\n" + markdown)
    if json_path:
        with open(json_path, "w", encoding="utf-8") as fh:
            json.dump(report, fh, ensure_ascii=False, indent=2)
        print(f"[OK] JSON: {json_path}")
    if md_path:
        with open(md_path, "w", encoding="utf-8") as fh:
            fh.write(markdown)
        print(f"[OK] Markdown: {md_path}")

    if report["verdict"] == "FAIL":
        return 1
    if strict and report["verdict"] == "WARN":
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
