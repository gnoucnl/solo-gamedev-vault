# Prompt 05: Tinh Chỉnh Cảm Giác Chơi ("Game Feel" / "Juice")

Dùng sau khi cơ chế đã chạy nhưng cảm giác điều khiển còn cứng hoặc nhạt:

```text
Đọc `@[đường_dẫn_script_cần_chỉnh]`.
Hiện tại cảm giác [nhảy / đánh / di chuyển / camera] đang bị [ví dụ: hơi trôi / chậm phản hồi / thiếu lực].

Hãy tinh chỉnh theo hướng sau mà KHÔNG phá vỡ logic cũ:
- [Ví dụ 1: Giữ nguyên độ cao nhảy tối đa, nhưng tăng trọng lực rơi lên 1.5x, thêm coyote time 0.1s và jump buffer 0.1s].
- [Ví dụ 2: Thêm hit-stop 0.04s, screen shake nhẹ và Tween co giãn squash-and-stretch khi tiếp đất].
Sau khi chỉnh, tự chạy test qua `godot` MCP và báo các biến `@export` tôi có thể bảo bạn tinh chỉnh thêm.
```
