---
name: godot4-master
description: >
  Master index for Godot 4.x GDScript game development (2D, 3D, UI, physics, signals, shaders, audio,
  resources, export for PC/Web/Android/iOS, headless testing). Use for any Godot 4 implementation task
  and read only the matching file inside references/ on demand.
---

# Godot 4 Master Skill (Progressive Disclosure)

Chỉ đọc **1–2 file** trong `references/` khớp đúng với việc đang làm để tiết kiệm token:

## Bản đồ tài liệu (`references/`)
- **Cú pháp GDScript chuẩn 4.x & typing:** `references/godot-gdscript.md`
- **Cây Node, Scene composition & Instancing:** `references/godot-nodes-scenes.md`
- **Signals, Groups & EventBus:** `references/godot-signals-groups.md`
- **Tách dữ liệu bằng Custom Resource:** `references/godot-resources.md`
- **Vật lý, Collision Layers/Masks & Raycast:** `references/godot-physics.md`
- **Di chuyển 2D (Platformer / Top-down):** `references/godot-2d-movement.md`
- **TileMapLayer & TileSet 2D:** `references/godot-tilemap.md`
- **3D Essentials (Camera, Light, WorldEnvironment, GLB):** `references/godot-3d-essentials.md`
- **UI Control, Anchors, Containers & Theme:** `references/godot-ui-control.md`
- **AnimationPlayer, AnimationTree & Tween:** `references/godot-animation.md`
- **Godot Shading Language (2D/3D `.gdshader`):** `references/godot-shaders.md`
- **AudioStreamPlayer, Buses & Mixing:** `references/godot-audio.md`
- **Export PC, Web (Single-threaded), Android & iOS:** `references/godot-export.md`
- **Test tự động không giao diện (`--headless`):** `references/godot-gdscript-headless-testing.md`
- **Multiplayer (nếu có):** `references/godot-multiplayer.md`

## Quy tắc sử dụng `godot` MCP (162 ops)
1. Luôn tra tham số chính xác bằng `godot_catalog {ops: [...]}` trước khi gọi `godot_call` lần đầu cho lệnh mới.
2. Khi dựng scene/gameplay mới: dùng MCP tạo scene/node/input/signals và luôn chạy `validate_scripts` + `run_project` + `game_screenshot` + `game_get_errors` để tự kiểm chứng trước khi trình người dùng duyệt.
3. Khi cần tài liệu API Godot mới hơn bộ skill tham chiếu, gọi **Context7** hoặc `lookup_godot_api`.
