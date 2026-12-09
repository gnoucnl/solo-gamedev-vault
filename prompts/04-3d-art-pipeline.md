# Prompt 04: Tạo & Làm Sạch Mô Hình 3D Đẹp Bằng Quy Trình 5 Tầng

Dùng khi cần tạo nhân vật, quái, vũ khí hoặc vật thể 3D mà không bị xấu / nặng / lỗi lưới:

```text
Kích hoạt skill `3d-asset-pipeline`. Tôi cần tạo asset 3D cho: [mô tả vật thể/nhân vật, ví dụ: Hiệp sĩ low-poly cầm khiên / Rương kho báu phong cách stylized].
Phong cách chung của game là: [Low-poly Stylized / Toon / Voxel], nền tảng chạy [PC + Web + Mobile].

Hãy thực hiện theo đúng quy trình 5 tầng:
1. Tầng 0: Đề xuất ngắn ngân sách Poly (tris), kích thước chuẩn (mét) và mô tả/concept 2D để tôi duyệt trước.
2. Tầng 1: Ưu tiên tìm asset CC0 sạch qua `blender` MCP (`search_assets` trên Poly Pizza / Poly Haven) hoặc dựng procedural bằng `execute_blender_code` (chỉ dùng AI Image-to-3D trên Hugging Face Spaces TRELLIS.2/Hunyuan3D nếu không có asset phù hợp, chưa dùng `generate_3d` tốn credit khi chưa hỏi tôi).
3. Tầng 2: Tự động chạy script `tools/blender/cleanup_and_export_glb.py` để gộp đỉnh trùng, giảm poly, chuẩn hóa tâm đáy, tạo collider `-col` và bake texture nếu cần.
4. Tầng 3: Gọi `look` chụp 2-3 góc (`max_size` vừa phải) tự kiểm tra lỗi lưới/màu trước rồi gửi ảnh cho tôi duyệt.
5. Tầng 4: Sau khi tôi duyệt, xuất `.glb` vào thư mục `res://assets/models/` và tạo Inherited Scene trong Godot kèm shader/ánh sáng đồng bộ.
```
