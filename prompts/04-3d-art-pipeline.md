# Prompt 04: Tạo & Làm Sạch Mô Hình 3D Đẹp Bằng Quy Trình 5 Tầng

Dùng khi cần tạo nhân vật, quái, vũ khí hoặc vật thể 3D mà không bị xấu / nặng / lỗi lưới:

```text
Kích hoạt skill `3d-asset-pipeline`. Đọc `references/ai-3d-tools-2026.md` để chọn nguồn và `references/art-direction-qa.md` để lấy style bible/QA.
Tôi cần tạo asset 3D cho: [mô tả vật thể/nhân vật, ví dụ: Hiệp sĩ low-poly cầm khiên / Rương kho báu stylized].
Phong cách chung: [Low-poly Stylized / Toon / Voxel], nền tảng [PC + Web + Mobile], VRAM máy tôi: [8GB / 16GB / 24GB+].

Hãy thực hiện theo đúng quy trình 5 tầng + gate:
1. Tầng 0: Chốt 3 tính từ style, palette, silhouette, ngân sách tris/texture/material và concept 2D; chờ tôi duyệt.
2. Tầng 1: Chọn nguồn theo thứ tự: CC0 kit (Kenney/Quaternius/Poly Pizza) → dựng procedural bằng `execute_blender_code` → AI image-to-3D.
   - Nếu dùng AI: ưu tiên TRELLIS.2 (MIT, cần ~24GB VRAM) hoặc Meshy/Tripo (báo rõ chi phí và license free tier).
   - Chỉ gọi `generate_3d` khi tôi đồng ý dùng credit/key riêng.
   - Kiểm tra license trước khi dùng (Hunyuan3D 2.1 loại trừ EU/UK/Hàn Quốc; free tier Meshy/Tripo không dùng thương mại).
3. Tầng 0b: Điền/chốt `docs/STYLE_BIBLE.md` (3 tính từ, palette hex, silhouette, tỷ lệ mét, shader) trước khi làm hàng loạt.
4. Tầng 2: Chạy `tools/blender/cleanup_and_export_glb.py` để merge, normals, decimate/retopo, UV, origin, `-col`; bake high-to-low nếu cần. Test trên Blender 5.2 LTS/5.3.
5. Tầng 3: Gọi `look` 2–3 góc (`max_size` 512–768) + chạy QA số học trước khi trình duyệt:
   ```powershell
   blender --background --factory-startup --python-exit-code 1 --python tools/blender/validate_asset.py -- --input <file.glb> --max-tris <budget> --height 1.8 --require-collider --json docs/qa/asset-report.json
   ```
   Exit code 1 = FAIL, phải sửa rồi chạy lại. WARN thì giải thích cho tôi lý do trước khi duyệt.
6. Tầng 4: Rig (Mixamo/AccuRIG/Rigify hoặc rig Tripo/Meshy), export `.glb` +Y Up, import Godot, test animation/collision trong scene thật.
7. Ghi tool/version/license vào `docs/ASSET_CREDITS.md` và `docs/ARCHITECTURE.md`; đính kèm `docs/qa/asset-report.json` trong báo cáo duyệt.
```
