# Prompt 06: Sửa Lỗi Nhanh Từ Log (Cấm AI Quét Toàn Bộ Dự Án)

Dùng khi gặp bug để tránh AI tự `grep` hàng loạt file gây đốt quota:

```text
Lỗi xảy ra ở: [mô tả 1 câu hành vi sai hoặc dán đúng 5-15 dòng Console Error].
Chỉ kiểm tra `@[File_1]` và `@[File_2]` (hoặc chạy `game_get_errors` qua MCP nếu lỗi runtime).

Yêu cầu:
1. Giải thích nguyên nhân gốc trong tối đa 2 câu.
2. Sửa tối thiểu đúng chỗ hỏng, không tái cấu trúc lan man sang các file không liên quan.
3. Chạy lại `validate_scripts` + `run_project` + `game_get_errors` xác nhận hết lỗi hoàn toàn.
```
