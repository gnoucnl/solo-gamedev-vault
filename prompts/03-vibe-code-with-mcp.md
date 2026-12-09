# Prompt 03: Ra Lệnh AI Tự Làm Toàn Bộ Qua MCP (Bạn Chỉ Duyệt)

Mở **1 phiên chat mới** sau khi đã duyệt file `specs/[ten_tinh_nang].md`:

```text
Đọc `AGENTS.md` và `@specs/[ten_tinh_nang].md`. Nếu cần tra API phiên bản mới, dùng Context7 hoặc `lookup_godot_api`.

Hãy tự thực hiện trọn vẹn tính năng này từ A-Z:
1. Viết script theo đúng kiến trúc (không sửa file ngoài phạm vi spec).
2. Dùng `godot` MCP (tạo/cập nhật scene `.tscn`, gắn node, gán script, nối signal, cấu hình `InputMap`).
3. Tự kiểm tra bằng `validate_scripts`, chạy game (`run_project`), kiểm tra `game_get_errors`, thao tác thử và chụp ảnh (`game_screenshot`) để chứng minh tính năng hoạt động thật.
4. Báo cáo ngắn gọn kết quả + ảnh chụp để tôi duyệt (không yêu cầu tôi tự bấm GUI).
```
