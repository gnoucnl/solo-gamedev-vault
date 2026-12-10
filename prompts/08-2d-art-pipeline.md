# Prompt 08: Pipeline 2D (Sprite, Tilemap, Atlas)

Dùng khi cần tạo/chỉnh sprite, animation, tileset hoặc atlas 2D:

```text
Kích hoạt skill `2d-sprite-tilemap-pipeline` và đọc `production-disciplines/references/performance.md` nếu file sắp nặng.
Tôi cần xử lý asset 2D cho: [nhân vật / enemy / tilemap / UI icon / VFX].
Phong cách: [Pixel Art / Hand-drawn / Vector], kích thước ô: [16x16 / 32x32 / 64x64], palette: [mô tả hoặc hex].
Nền tảng: [PC + Web + Mobile].

Hãy làm theo thứ tự:
1. Đề xuất kích thước canvas, số frame animation, pivot và ngân sách texture; chờ tôi duyệt.
2. Ưu tiên asset CC0 có license rõ; nếu tự tạo, dùng script trong skill để tạo/cắt sheet.
3. Chuẩn hóa: trim viền thừa, đặt pivot đáy-giữa, đặt tên `[entity]_[action]_[index]`.
4. Tạo atlas/tileset đúng chuẩn engine và cấu hình import (Nearest cho pixel art, không filter).
5. Tự kiểm tra bằng ảnh preview + báo dung lượng atlas và số draw call ước tính.
6. Ghi nguồn/license vào `docs/ASSET_CREDITS.md`.
```
