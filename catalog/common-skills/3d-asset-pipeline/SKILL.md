---
name: 3d-asset-pipeline
description: >
  End-to-end 5-stage 3D game asset pipeline combining 2D concept approval, free CC0/AI cloud
  sourcing (Poly Pizza, Poly Haven, Hugging Face TRELLIS.2/Hunyuan3D), automated Blender bpy
  cleanup/retopology/UV/baking, Blender MCP visual look verification, rigging (Mixamo/AccuRIG/Rigify),
  and Godot/Unity GLB export with stylized shaders. Use whenever creating or fixing 3D models/props/characters.
---

# 3D Asset Pipeline Skill (Giải pháp kết hợp đa công cụ cho Solo Dev 0đ)

> **Nguyên tắc vàng:** Không có công cụ AI nào tạo 1 phát ra ngay model 3D đẹp, nhẹ, sạch lưới và đúng ý. Luôn chạy quy trình **5 tầng + Duyệt theo cổng** để vừa đẹp mắt, vừa chạy mượt trên Web/Mobile, vừa tiết kiệm token.

---

## Tầng 0: Chốt Concept 2D & Ngân sách kỹ thuật (Rẻ nhất — Duyệt trước khi làm 3D)
Trước khi gọi bất kỳ công cụ 3D nào:
1. Hỏi/chốt với người dùng:
   - **Phong cách đồng bộ (Art Style):** Low-poly Stylized / Voxel / Semi-realistic? *(Gợi ý: Low-poly / Stylized + Toon Shader dễ đẹp đồng đều nhất cho solo dev và nhẹ cho Web/Mobile).*
   - **Vai trò & Ngân sách Poly (Triangle Budget):**
     - Prop nhỏ / Đạn / Đá: **200 – 1,500 tris**
     - Vũ khí / Vật phẩm / Cây cối: **500 – 3,000 tris**
     - Nhân vật chính / Quái: **2,000 – 12,000 tris** (Web/Mobile ưu tiên < 6,000 tris)
   - **Kích thước thế giới (1 unit = 1 mét):** Nhân vật chuẩn cao ~1.8m.
2. Nếu là Hero Asset (nhân vật chính, boss, công trình chính): tạo/chọn **ảnh Concept 2D** góc chính diện trên nền trơn trước và **đưa người dùng duyệt dáng & màu sắc** trước khi chuyển sang 3D.

---

## Tầng 1: Tạo / Tìm Base Mesh (Theo thứ tự ưu tiên 0đ)

1. **Ưu tiên #1 — Kho CC0 miễn phí (Nhanh nhất, lưới sạch sẵn):**
   - Gọi `blender` MCP: `search_assets` trên **Poly Pizza** (low-poly CC0), **Poly Haven** (PBR textures, props, HDRIs) hoặc **Sketchfab** (lọc CC0/free) → `import_asset`.
   - Nguồn ngoài miễn phí: **Quaternius** (nhân vật có sẵn rig + animation), **Kenney.nl** (modular kits).
2. **Ưu tiên #2 — Đồ hình khối / Kiến trúc / Vũ khí đối xứng (AI tự code `bpy`):**
   - Dùng `execute_blender_code` viết script Python dựng trực tiếp trong Blender (tường, cầu thang, hòm, kiếm, bàn ghế, cảnh quan) + gán PBR từ Poly Haven. Kết quả sắc nét, đúng tỷ lệ tuyệt đối, không bị méo như AI mesh.
3. **Ưu tiên #3 — Tạo mới bằng AI Image-to-3D (Miễn phí Cloud cho VRAM 8GB):**
   - Máy VRAM 8GB **không nên** chạy local TRELLIS.2 / Hunyuan3D-2.1 (thường cần 16–24GB+ VRAM).
   - Thay vào đó, đưa ảnh Concept 2D nền trong suốt lên **Hugging Face Spaces** miễn phí (`microsoft/TRELLIS.2` hoặc `tencent/Hunyuan3D-2.1`) → tải `.glb` về đưa vào Blender.
   - *Cảnh báo chi phí:* Tool `generate_3d` trong `blender` MCP có thể dùng credit/API key trả phí tùy cấu hình add-on; **chỉ gọi khi người dùng đồng ý dùng credit/key riêng**, mặc định ưu tiên nguồn free ở trên.

---

## Tầng 2: Tự động hóa "Tẩy rửa" Mesh trong Blender (`execute_blender_code`)

Model AI sinh ra thường có hàng chục nghìn tam giác rối, đỉnh trùng, lệch tâm và thiếu collider. AI phải tự chạy script chuẩn hóa (có sẵn bản mẫu ở `tools/blender/cleanup_and_export_glb.py` trong dự án hoặc `<VAULT>/blender-scripts/`):
1. **Dọn hình học:** `Merge by Distance` (xóa đỉnh trùng) → xóa chi tiết rời nhỏ (`Loose Parts`) → tính lại pháp tuyến (`Recalculate Normals Outside`).
2. **Giảm Poly & Giữ chi tiết (Retopo + Bake):**
   - Nếu là vật tĩnh (Props): dùng **Decimate** (Collapse/Planar) hoặc **Voxel/Quadriflow Remesh** đưa về đúng Poly Budget.
   - Nếu cần giữ độ sắc nét của texture từ bản High-Poly AI sang bản Low-Poly sạch UV: chạy script `tools/blender/bake_high_to_low.py` (Smart UV Project cho bản Low → Cycles **Selected to Active** nướng Diffuse & Normal Map).
3. **Chuẩn hóa Tọa độ & Va chạm:**
   - `Apply All Transforms` (Location/Rotation/Scale).
   - Đưa Origin về **tâm đáy (`Z = 0`)** cho nhân vật/đồ vật đặt sàn (hoặc tâm khối cho vật bay/đạn).
   - Tự tạo mesh va chạm đơn giản (Box/Convex Hull) đặt tên hậu tố **`-col`** (để Godot tự nhận làm CollisionShape khi import, không dùng mesh chi tiết làm collider!).

---

## Tầng 3: Vòng lặp Tự soi bằng Mắt (`look` trong Blender MCP)

1. Gọi `look` ở tối thiểu 2–3 góc (chính diện, nghiêng 3/4, cận cảnh nếu cần).
2. **Mẹo tiết kiệm token:** Truyền `max_size` vừa phải (512–768px) khi tự kiểm tra; chỉ render ảnh rõ hơn lúc trình người dùng duyệt cuối.
3. Tự kiểm tra:
   - Có bị thủng mặt, mặt tối đen (ngược normal), lơ lửng khỏi sàn, hay sai tỷ lệ so với hộp chuẩn 1.8m không?
   - Nếu lỗi → AI tự sửa bằng `execute_blender_code` rồi `look` lại.
   - Đạt chuẩn → **Chụp ảnh gửi người dùng duyệt ("Duyệt mẫu 3D này chưa?")**.

---

## Tầng 4: Rigging, Animation & Làm đẹp trong Engine (Godot / Unity)

1. **Với nhân vật/quái cần chuyển động:**
   - Xuất `.fbx` / `.obj` đối xứng, hướng mặt chuẩn → đưa qua **Mixamo** (miễn phí thương mại, tự gắn xương + kho animation chạy/nhảy/đánh) hoặc **AccuRIG** (app Windows free, auto-rig cả ngón tay) hoặc tạo xương bằng **Blender Rigify** qua Python.
2. **Xuất `.glb` sang Godot 4:**
   - Định dạng **glTF 2.0 Binary (`.glb`)**, hướng `+Y Up`, bật Apply Modifiers & Animations.
   - Trong Godot: **KHÔNG sửa trực tiếp file `.glb`**. Tạo **New Inherited Scene** từ `.glb`, rồi mới gắn Script, Area/Hurtbox, VFX.
3. **Bí quyết làm đồ Low-Poly / AI trông ĐẸP NHƯ GAME STUDIO (0đ):**
   - Đừng cố tăng đa giác! Hãy dùng **WorldEnvironment** (Glow/Bloom nhẹ, Fog xa, Ambient Light hài hòa, DirectionalLight + Shadow mềm) kết hợp **Toon / Rim-light / Outline `.gdshader`** trong Godot để đồng bộ hóa mọi asset từ nhiều nguồn về chung 1 phong cách nghệ thuật!
