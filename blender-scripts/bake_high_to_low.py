"""
Blender bpy automation: Bake Diffuse (Base Color) and Tangent Normal maps
from a high-poly AI mesh onto a clean, UV-unwrapped low-poly mesh using Cycles.

Safe against localized shader node names (always looks up nodes by type).
"""

import os
import math
import bpy


def _set_cycles_engine(scene):
    try:
        scene.render.engine = "CYCLES"
    except TypeError as exc:
        raise RuntimeError(f"Cycles render engine unavailable: {exc}") from exc
    # Use CPU if GPU isn't configured, fast enough for 512-1024 bakes
    scene.cycles.device = "CPU"
    scene.cycles.samples = 16


def bake_high_to_low(
    high_obj_name: str,
    low_obj_name: str,
    output_dir: str,
    tex_size: int = 1024,
    ray_distance: float = 0.05,
    cage_extrusion: float = 0.03,
):
    scene = bpy.context.scene
    high_obj = bpy.data.objects.get(high_obj_name)
    low_obj = bpy.data.objects.get(low_obj_name)
    if not high_obj or not low_obj:
        raise ValueError(f"Missing objects: high={high_obj_name}, low={low_obj_name}")

    os.makedirs(output_dir, exist_ok=True)
    _set_cycles_engine(scene)

    # Ensure low-poly mesh has UV map
    bpy.ops.object.select_all(action="DESELECT")
    low_obj.select_set(True)
    bpy.context.view_layer.objects.active = low_obj
    if not low_obj.data.uv_layers:
        bpy.ops.object.mode_set(mode="EDIT")
        bpy.ops.mesh.select_all(action="SELECT")
        bpy.ops.uv.smart_project(angle_limit=math.radians(66.0), island_margin=0.02)
        bpy.ops.object.mode_set(mode="OBJECT")

    # Create fresh material on low-poly mesh
    mat = bpy.data.materials.new(name=f"{low_obj.name}_BakedMat")
    mat.use_nodes = True
    nodes = mat.node_tree.nodes
    links = mat.node_tree.links

    bsdf = next((n for n in nodes if n.type == "BSDF_PRINCIPLED"), None)
    if bsdf is None:
        bsdf = nodes.new("ShaderNodeBsdfPrincipled")

    low_obj.data.materials.clear()
    low_obj.data.materials.append(mat)

    # Common Selected-to-Active bake settings
    scene.render.bake.use_selected_to_active = True
    scene.render.bake.max_ray_distance = ray_distance
    scene.render.bake.cage_extrusion = cage_extrusion
    scene.render.bake.margin = 8

    # 1. Bake Diffuse Color (albedo only, no direct/indirect lighting baked in)
    diff_img = bpy.data.images.new(f"{low_obj.name}_Albedo", width=tex_size, height=tex_size, alpha=False)
    diff_node = nodes.new("ShaderNodeTexImage")
    diff_node.image = diff_img
    nodes.active = diff_node

    bpy.ops.object.select_all(action="DESELECT")
    high_obj.select_set(True)
    low_obj.select_set(True)
    bpy.context.view_layer.objects.active = low_obj

    scene.render.bake.use_pass_direct = False
    scene.render.bake.use_pass_indirect = False
    scene.render.bake.use_pass_color = True
    bpy.ops.object.bake(type="DIFFUSE")

    diff_path = os.path.join(output_dir, f"{low_obj.name}_albedo.png")
    diff_img.filepath_raw = diff_path
    diff_img.file_format = "PNG"
    diff_img.save()

    # 2. Bake Tangent Normal Map
    norm_img = bpy.data.images.new(f"{low_obj.name}_Normal", width=tex_size, height=tex_size, alpha=False)
    norm_img.colorspace_settings.name = "Non-Color"
    norm_node = nodes.new("ShaderNodeTexImage")
    norm_node.image = norm_img
    nodes.active = norm_node

    bpy.ops.object.bake(type="NORMAL")
    norm_path = os.path.join(output_dir, f"{low_obj.name}_normal.png")
    norm_img.filepath_raw = norm_path
    norm_img.file_format = "PNG"
    norm_img.save()

    # Wire baked maps into Principled BSDF
    base_input = next((inp for inp in bsdf.inputs if inp.name == "Base Color"), bsdf.inputs[0])
    links.new(diff_node.outputs[0], base_input)

    norm_map_node = nodes.new("ShaderNodeNormalMap")
    links.new(norm_node.outputs[0], norm_map_node.inputs["Color"])
    norm_input = next((inp for inp in bsdf.inputs if inp.name == "Normal"), None)
    if norm_input is not None:
        links.new(norm_map_node.outputs[0], norm_input)

    return {"albedo": diff_path, "normal": norm_path, "material": mat.name}
