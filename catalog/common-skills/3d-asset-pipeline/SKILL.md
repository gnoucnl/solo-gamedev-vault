---
name: 3d-asset-pipeline
description: >
  End-to-end 3D game asset pipeline: art direction & budgets -> 2D concept approval -> free CC0/AI
  sourcing (Poly Pizza, Poly Haven, Quaternius; TRELLIS.2, Meshy, Tripo, Hunyuan3D) -> automated
  Blender 5.x bpy cleanup/retopo/UV/baking -> Blender MCP visual QA -> rigging (Mixamo/AccuRIG/Rigify)
  -> Godot/Unity GLB export with stylized shaders. Use whenever creating or fixing 3D models/props/characters.
  Read `references/ai-3d-tools-2026.md` before choosing an AI generator, and
  `references/art-direction-qa.md` before approving an asset.
---

# 3D Asset Pipeline Skill (Giải pháp kết hợp đa công cụ cho Solo Dev 0đ)

> **Nguyên tắc vàng:** Không có công cụ AI nào tạo 1 phát ra ngay model 3D đẹp, nhẹ, sạch lưới và đúng ý. Luôn chạy quy trình **5 tầng + Duyệt theo cổng** để vừa đẹp mắt, vừa chạy mượt trên Web/Mobile, vừa tiết kiệm token.

## 0. Đủ hay chưa? (đọc trước)

- **Đủ để prototype/vertical slice 3D:** có quy trình + script dọn mesh + checklist QA.
- **Chưa đủ để tự làm nhân vật 3D thương mại chất lượng cao:** AI chỉ tạo base mesh; retopo, UV, rig, skin weight, animation, art direction vẫn cần mắt người hoặc thuê ngoài.
- **Khuyến nghị solo:** low-poly/stylized, prop & môi trường dùng CC0/modular kit, nhân vật dùng Tripo/Meshy hoặc TRELLIS.2 rồi dọn tay; tránh nhân vật cận mặt nếu chưa có artist.
- **Chọn công cụ & license:** `references/ai-3d-tools-2026.md`.
- **Style bible + QA:** `references/art-direction-qa.md`.

## Bản đồ tài liệu

| Việc đang làm | Đọc file |
| :--- | :--- |
| Chọn AI generator, license, MCP, Blender 5.x | `references/ai-3d-tools-2026.md` |
| Style bible, budget, QA, lỗi thường gặp, Godot 4.7 | `references/art-direction-qa.md` |

---

## Tầng 0: Chốt Concept 2D & Ngân sách kỹ thuật (Rẻ nhất — Duyệt trước khi làm 3D)
Trước khi gọi bất kỳ công cụ 3D nào:
1. Hỏi/chốt với người dùng:
   - **Phong cách đồng bộ (Art Style):** Low-poly Stylized / Voxel / Semi-realistic? *(Gợi ý: Low-poly / Stylized + Toon Shader dễ đẹp đồng đều nhất cho solo dev và nhẹ cho Web/Mobile).*
   - **3 tính từ + palette + silhouette** theo `references/art-direction-qa.md`; asset không khớp style bible thì trả lại.
   - **Vai trò & Ngân sách Poly (Triangle Budget):**
     - Prop nhỏ / Đạn / Đá: **200 – 1,500 tris**
     - Vũ khí / Vật phẩm / Cây cối: **500 – 3,000 tris**
     - Nhân vật chính / Quái: **2,000 – 12,000 tris** (Web/Mobile ưu tiên < 6,000 tris)
     - Boss/hero: **8,000 – 30,000 tris** (chỉ PC/console)
   - **Kích thước thế giới (1 unit = 1 mét):** Nhân vật chuẩn cao ~1.8m.
2. Nếu là Hero Asset (nhân vật chính, boss, công trình chính): tạo/chọn **ảnh Concept 2D** góc chính diện trên nền trơn trước và **đưa người dùng duyệt dáng & màu sắc** trước khi chuyển sang 3D.
3. Xác định **asset nào KHÔNG nên dùng AI** (nhân vật cận mặt, logo, animation tay phức tạp) — xem `references/ai-3d-tools-2026.md` mục 6.

---

## Tầng 1: Tạo / Tìm Base Mesh (Theo thứ tự ưu tiên 0đ)

1. **Ưu tiên #1 — Kho CC0 / modular kit (Nhanh nhất, lưới sạch sẵn):**
   - Gọi `blender` MCP: `search_assets` trên **Poly Pizza** (low-poly CC0), **Poly Haven** (PBR textures, props, HDRIs) hoặc **Sketchfab** (lọc CC0/free) → `import_asset`.
   - Nguồn ngoài miễn phí: **Quaternius** (nhân vật có sẵn rig + animation), **Kenney.nl** (modular kits), **Poly Pizza**.
2. **Ưu tiên #2 — Đồ hình khối / Kiến trúc / Vũ khí đối xứng (AI tự code `bpy`):**
   - Dùng `execute_blender_code` viết script Python dựng trực tiếp trong Blender (tường, cầu thang, hòm, kiếm, bàn ghế, cảnh quan) + gán PBR từ Poly Haven. Kết quả sắc nét, đúng tỷ lệ tuyệt đối, không bị méo như AI mesh.
3. **Ưu tiên #3 — Tạo mới bằng AI Image-to-3D (chọn theo license & VRAM):**
   - **TRELLIS.2 (MIT, open weights):** chất lượng cao, PBR, cần ~24 GB VRAM; ComfyUI native từ 8/2026. Phù hợp prop/nhân vật khi có GPU mạnh.
   - **Hunyuan3D 2.1 (open weights):** ~10 GB shape / 21 GB texture; **license loại trừ EU/UK/Hàn Quốc**, kiểm tra trước khi ship. Bản 3.x chỉ hosted (3.0/3.1/3.5/3.6; PolyGen 3.0 cho quad low/mid-poly ~15s, tới 60k face).
   - **Meshy 7.5 / Tripo v3.5/P2.0 (hosted):** có low-poly/quad + rig/animation; free tier **không dùng thương mại** (Meshy free CC BY, Tripo free non-commercial). Dùng khi cần game-ready nhanh và chấp nhận trả phí.
   - **Quy tắc:** chỉ gọi `generate_3d` khi bạn đồng ý dùng credit/key riêng; mặc định ưu tiên CC0 hoặc TRELLIS.2. Đọc `references/ai-3d-tools-2026.md` trước khi chọn.
4. **Ảnh đầu vào:** nền trơn, một vật thể, đủ sáng, nhân vật T/A-pose, tay rõ ngón; nhiều view (2–4) nếu tool hỗ trợ.

---

## Tầng 2: Tự động hóa "Tẩy rửa" Mesh trong Blender (`execute_blender_code`)

> **Blender 5.x:** 5.2 LTS là bản ổn định cho production; 5.3 mới hơn. Blender 5.0 đổi color management, FBX importer (`bpy.ops.wm.fbx_import`), bỏ Collada. Script trong vault chỉ dùng GLB export, nhưng phải test `--background` trước khi batch. Ghi version Blender vào `docs/ARCHITECTURE.md`.

Model AI sinh ra thường có hàng chục nghìn tam giác rối, đỉnh trùng, lệch tâm và thiếu collider. AI phải tự chạy script chuẩn hóa (có sẵn bản mẫu ở `tools/blender/cleanup_and_export_glb.py` trong dự án hoặc `<VAULT>/blender-scripts/`):
1. **Dọn hình học:** `Merge by Distance` (xóa đỉnh trùng) → xóa chi tiết rời nhỏ (`Loose Parts`) → tính lại pháp tuyến (`Recalculate Normals Outside`).
2. **Giảm Poly & Giữ chi tiết (Retopo + Bake):**
   - Nếu là vật tĩnh (Props): dùng **Decimate** (Collapse/Planar) hoặc **Voxel/Quadriflow Remesh** đưa về đúng Poly Budget.
   - Nếu cần giữ độ sắc nét của texture từ bản High-Poly AI sang bản Low-Poly sạch UV: chạy script `tools/blender/bake_high_to_low.py` (Smart UV Project cho bản Low → Cycles **Selected to Active** nướng Diffuse & Normal Map).
   - Với nhân vật: ưu tiên **retopo tay/quad remesh** ở vùng biến dạng (vai, hông, đầu gối); decimate thẳng dễ làm biến dạng khi rig.
3. **Chuẩn hóa Tọa độ & Va chạm:**
   - `Apply All Transforms` (Location/Rotation/Scale).
   - Đưa Origin về **tâm đáy (`Z = 0`)** cho nhân vật/đồ vật đặt sàn (hoặc tâm khối cho vật bay/đạn).
   - Tự tạo mesh va chạm đơn giản (Box/Convex Hull) đặt tên hậu tố **`-col`** (để Godot tự nhận làm CollisionShape khi import, không dùng mesh chi tiết làm collider!).
   - Kiểm tra bằng **hộp chuẩn 1.8m** và một prop đã biết kích thước.

---

## Tầng 3: Vòng lặp Tự soi bằng Mắt (`look` trong Blender MCP)

1. Gọi `look` ở tối thiểu 2–3 góc (chính diện, nghiêng 3/4, cận cảnh nếu cần).
2. **Mẹo tiết kiệm token:** Truyền `max_size` vừa phải (512–768px) khi tự kiểm tra; chỉ render ảnh rõ hơn lúc trình người dùng duyệt cuối.
3. **Tự kiểm tra theo checklist `references/art-direction-qa.md`:**
   - Có bị thủng mặt, mặt tối đen (ngược normal), lơ lửng khỏi sàn, hay sai tỷ lệ so với hộp chuẩn 1.8m không?
   - Có khớp style bible (3 tính từ, palette, silhouette) không?
   - Có vượt budget tris/texture/material không?
   - Nếu lỗi → AI tự sửa bằng `execute_blender_code` rồi `look` lại.
   - Đạt chuẩn → **Chụp ảnh gửi người dùng duyệt ("Duyệt mẫu 3D này chưa?")**.
4. **Chạy QA số học trước khi duyệt** (đừng chỉ nhìn):
   ```powershell
   blender --background --factory-startup --python-exit-code 1 `
     --python tools/blender/validate_asset.py -- `
     --input assets/3d/ten-asset.glb --max-tris 3000 --height 1.8 --require-collider `
     --json docs/qa/asset-report.json
   ```
   - `validate_asset.py` chặn: vượt tris, quá nhiều material, texture quá lớn, thiếu UV, normal/non-manifold, scale chưa apply, origin không ở sàn, sai chiều cao, thiếu `-col`, collider quá chi tiết.
   - Exit code 1 = FAIL, phải sửa. `--strict` biến WARN thành FAIL nếu muốn cực kỳ khắt khe.
   - Khi chạy headless luôn thêm `--python-exit-code 1`, nếu không Blender trả exit 0 dù script lỗi.
5. Không duyệt asset chỉ vì "trông ổn" ở góc đẹp; phải xem ở khoảng cách gameplay và trong scene thật.

---

## Tầng 4: Rigging, Animation & Làm đẹp trong Engine (Godot / Unity)

1. **Với nhân vật/quái cần chuyển động:**
   - Xuất `.fbx` / `.obj` đối xứng, hướng mặt chuẩn → đưa qua **Mixamo** (miễn phí thương mại, tự gắn xương + kho animation chạy/nhảy/đánh) hoặc **AccuRIG** (app Windows free, auto-rig cả ngón tay) hoặc tạo xương bằng **Blender Rigify** qua Python.
   - Hoặc dùng rig có sẵn của **Tripo** (biped/quadruped...) / **Meshy** (biped, 600+ motion) nếu chấp nhận trả phí.
   - Kiểm tra skin weight ở vai/hông/đầu gối; auto-rig thường rách ở vùng này.
2. **Xuất `.glb` sang Godot 4:**
   - Định dạng **glTF 2.0 Binary (`.glb`)**, hướng `+Y Up`, bật Apply Modifiers & Animations.
   - Trong Godot: **KHÔNG sửa trực tiếp file `.glb`**. Tạo **New Inherited Scene** từ `.glb`, rồi mới gắn Script, Area/Hurtbox, VFX.
   - Test import, animation loop, root motion, collision `-col` trong engine trước khi duyệt.
3. **Bí quyết làm đồ Low-Poly / AI trông ĐẸP NHƯ GAME STUDIO (0đ):**
   - Đừng cố tăng đa giác! Hãy dùng **WorldEnvironment** (Glow/Bloom nhẹ, Fog xa, Ambient Light hài hòa, DirectionalLight + Shadow mềm) kết hợp **Toon / Rim-light / Outline `.gdshader`** trong Godot để đồng bộ hóa mọi asset từ nhiều nguồn về chung 1 phong cách nghệ thuật!
   - **Godot 4.7+:** dùng **AreaLight3D** cho đèn chữ nhật (màn hình, cửa sổ, biển), **HDR output** nếu màn hình hỗ trợ, **MeshLibrary editor + vertex snapping** để dựng modular kit nhanh.
4. **Gate cuối:** asset chỉ được coi là xong khi qua `references/art-direction-qa.md` mục 3 và hiển thị đúng trong scene gameplay thật.
