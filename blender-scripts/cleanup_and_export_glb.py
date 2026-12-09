"""
Blender bpy automation: Clean up AI/downloaded 3D mesh, normalize scale & origin,
decimate to target triangle budget, optionally generate a simple `-col` collision
proxy for Godot 4, and export a game-ready GLB (+Y Up).

Can be executed via Blender MCP `execute_blender_code` or headless:
  blender --background input.glb --python cleanup_and_export_glb.py -- --out out.glb --max-tris 3000
"""

import os
import sys
import math
import bpy
import bmesh
from mathutils import Vector


def cleanup_and_normalize(
    obj_name: str = None,
    target_height_m: float = 1.8,
    max_tris: int = 4000,
    origin_at_bottom: bool = True,
    add_godot_collision_box: bool = True,
    export_glb_path: str = None,
):
    # Pick target mesh object(s)
    if obj_name and obj_name in bpy.data.objects:
        objs = [bpy.data.objects[obj_name]]
    else:
        objs = [o for o in bpy.context.scene.objects if o.type == "MESH" and not o.name.endswith("-col")]

    if not objs:
        raise RuntimeError("No MESH objects found to clean up.")

    # Deselect all first
    bpy.ops.object.select_all(action="DESELECT")

    for obj in objs:
        bpy.context.view_layer.objects.active = obj
        obj.select_set(True)

        # 1. Remove duplicate vertices & recalculate outward normals
        bpy.ops.object.mode_set(mode="EDIT")
        bm = bmesh.from_edit_mesh(obj.data)
        bmesh.ops.remove_doubles(bm, verts=bm.verts, dist=0.0005)
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces)
        bmesh.update_edit_mesh(obj.data)
        bpy.ops.object.mode_set(mode="OBJECT")

        # 2. Apply existing transforms before measuring bounding box
        bpy.ops.object.transform_apply(location=False, rotation=True, scale=True)

        # 3. Decimate if triangle count exceeds budget
        tri_count = sum(max(1, len(p.vertices) - 2) for p in obj.data.polygons)
        if max_tris > 0 and tri_count > max_tris:
            ratio = max(0.05, min(1.0, float(max_tris) / float(tri_count)))
            mod = obj.modifiers.new(name="AutoDecimate", type="DECIMATE")
            mod.decimate_type = "COLLAPSE"
            mod.ratio = ratio
            bpy.ops.object.modifier_apply(modifier=mod.name)

        # 4. Ensure UV map exists (Smart UV Project if missing)
        if not obj.data.uv_layers:
            bpy.ops.object.mode_set(mode="EDIT")
            bpy.ops.mesh.select_all(action="SELECT")
            bpy.ops.uv.smart_project(angle_limit=math.radians(66.0), island_margin=0.02)
            bpy.ops.object.mode_set(mode="OBJECT")

        obj.select_set(False)

    # 5. Compute combined world bounding box for scale & origin normalization
    min_v = Vector((float("inf"), float("inf"), float("inf")))
    max_v = Vector((float("-inf"), float("-inf"), float("-inf")))
    for obj in objs:
        for corner in obj.bound_box:
            wc = obj.matrix_world @ Vector(corner)
            min_v.x = min(min_v.x, wc.x)
            min_v.y = min(min_v.y, wc.y)
            min_v.z = min(min_v.z, wc.z)
            max_v.x = max(max_v.x, wc.x)
            max_v.y = max(max_v.y, wc.y)
            max_v.z = max(max_v.z, wc.z)

    current_height = max(0.0001, max_v.z - min_v.z)
    scale_factor = (target_height_m / current_height) if target_height_m and target_height_m > 0 else 1.0

    center_x = (min_v.x + max_v.x) * 0.5
    center_y = (min_v.y + max_v.y) * 0.5
    anchor_z = min_v.z if origin_at_bottom else (min_v.z + max_v.z) * 0.5
    offset = Vector((-center_x, -center_y, -anchor_z))

    for obj in objs:
        obj.location = (obj.location + offset) * scale_factor
        obj.scale = obj.scale * scale_factor
        obj.select_set(True)
        bpy.context.view_layer.objects.active = obj
        bpy.ops.object.transform_apply(location=True, rotation=True, scale=True)
        obj.select_set(False)

    # 6. Optional Godot `-col` simplified collision box proxy
    if add_godot_collision_box:
        primary = objs[0]
        col_name = f"{primary.name}-col"
        if col_name in bpy.data.objects:
            bpy.data.objects.remove(bpy.data.objects[col_name], do_unlink=True)

        size_x = max(0.05, (max_v.x - min_v.x) * scale_factor)
        size_y = max(0.05, (max_v.y - min_v.y) * scale_factor)
        size_z = max(0.05, (max_v.z - min_v.z) * scale_factor)
        box_z = (size_z * 0.5) if origin_at_bottom else 0.0

        bpy.ops.mesh.primitive_cube_add(size=1.0, location=(0.0, 0.0, box_z))
        col_obj = bpy.context.active_object
        col_obj.name = col_name
        col_obj.scale = (size_x, size_y, size_z)
        bpy.ops.object.transform_apply(location=False, rotation=False, scale=True)
        col_obj.display_type = "WIRE"

    # 7. Export GLB if path provided
    if export_glb_path:
        os.makedirs(os.path.dirname(os.path.abspath(export_glb_path)), exist_ok=True)
        bpy.ops.object.select_all(action="DESELECT")
        for obj in objs:
            obj.select_set(True)
        if add_godot_collision_box:
            col_name = f"{objs[0].name}-col"
            if col_name in bpy.data.objects:
                bpy.data.objects[col_name].select_set(True)

        bpy.ops.export_scene.gltf(
            filepath=export_glb_path,
            export_format="GLB",
            use_selection=True,
            export_yup=True,
            export_apply=True,
        )

    final_tris = sum(sum(max(1, len(p.vertices) - 2) for p in o.data.polygons) for o in objs)
    return {
        "cleaned_objects": [o.name for o in objs],
        "final_triangles": final_tris,
        "exported_glb": export_glb_path,
    }


if __name__ == "__main__" and "--" in sys.argv:
    args = sys.argv[sys.argv.index("--") + 1:]
    out_path = None
    max_tris_arg = 4000
    height_arg = 1.8
    for i, a in enumerate(args):
        if a == "--out" and i + 1 < len(args):
            out_path = args[i + 1]
        elif a == "--max-tris" and i + 1 < len(args):
            max_tris_arg = int(args[i + 1])
        elif a == "--height" and i + 1 < len(args):
            height_arg = float(args[i + 1])
    result = cleanup_and_normalize(
        target_height_m=height_arg,
        max_tris=max_tris_arg,
        export_glb_path=out_path,
    )
    print("CLEANUP_RESULT:", result)
