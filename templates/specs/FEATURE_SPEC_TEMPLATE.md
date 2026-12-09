# Feature Spec: [Tên tính năng]

> **Quy tắc Spec-Driven Development:** Viết xong spec ngắn này và được người dùng duyệt trước khi AI viết code, giúp giảm 50%–70% lượt sửa sai tốn quota.

## 1. Mục tiêu & Phạm vi
- **Tính năng làm gì:** ...
- **KHÔNG đụng vào:** (Liệt kê file/hệ thống không được sửa ngoài phạm vi)

## 2. Kiến trúc dữ liệu & Giao tiếp
- **Scene / Node / Script dự kiến:**
  - `res://...`
- **Dữ liệu chỉnh được (Inspector / Resource / ScriptableObject):**
  - `@export var ...`
- **Tín hiệu (Signals / Events) phát ra & lắng nghe:**
  - Phát: `...`
  - Nhận: `...`

## 3. Luồng hoạt động & Trường hợp biên (Edge Cases)
1. Bình thường: ...
2. Va chạm / Cạn tài nguyên / Đang trong trạng thái khác (cooldown, stunned, pause): ...
3. Tương thích PC/Web & Mobile (nếu có input): ...

## 4. Tiêu chí hoàn thành (Done Criteria — AI phải tự kiểm tra trước khi trình duyệt)
- [ ] Script không lỗi compile / cảnh báo (`validate_scripts` / `get_project_diagnostics`)
- [ ] Chạy thử thực tế không có runtime error (`game_get_errors` rỗng)
- [ ] Chụp ảnh / video / kết quả test gửi người dùng duyệt trực quan
- [ ] Sẵn sàng `git commit` checkpoint
