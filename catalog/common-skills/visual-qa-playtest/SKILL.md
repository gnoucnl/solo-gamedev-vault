---
name: visual-qa-playtest
description: >
  Agent-first visual QA and automated playtesting loop. AI runs validation, boots the game,
  simulates inputs, checks logs/errors, inspects UI/viewport screenshots across desktop and
  mobile aspect ratios before asking the user to review. Use after building any gameplay or UI feature.
---

# Visual QA & Automated Playtest Skill (AI tự kiểm tra trước — Người dùng chỉ duyệt)

> **Mục tiêu:** Chặn đứng "lỗi im lặng" (0 compile error nhưng nhân vật không di chuyển, UI tràn màn hình, collider lệch, nút bấm chết) trước khi gọi người dùng vào xem.

---

## 1. Vòng lặp kiểm chứng cho Godot 4 (qua `godot` MCP)
Mỗi khi làm xong 1 scene hoặc tính năng:
1. **Kiểm tra tĩnh:** Gọi `godot_call` → `validate_scripts` và `get_project_diagnostics`. Mọi lỗi đỏ phải sửa xong 100%.
2. **Khởi chạy thật & Bắt lỗi Runtime:**
   - Gọi `run_project` → đợi ngắn (`game_wait`) → gọi `game_get_errors` và `game_get_logs`.
3. **Kiểm tra bằng mắt (`game_screenshot`):**
   - Chụp ảnh trạng thái ban đầu (`game_screenshot`).
   - Giả lập thao tác thật: `game_key_press` / `game_key_hold` / `game_click` / `game_touch` → chụp lại ảnh thứ 2 để xác nhận nhân vật/UI thực sự phản hồi đúng!
   - Kiểm tra bố cục UI (`game_get_ui`) xem text/nút bấm có bị che khuất hay chồng lấn không.
4. **Tắt game sạch sẽ:** Gọi `stop_project` trước khi báo kết quả.
5. **Trình bày cho người dùng duyệt:** Chỉ gửi ảnh đẹp, tóm tắt 2–3 dòng những gì AI đã kiểm tra đạt, và hỏi người dùng muốn chỉnh "cảm giác" (game feel) gì thêm không.

---

## 2. Vòng lặp kiểm chứng cho Game Web (Godot Web Export / Phaser)
1. Khởi chạy local HTTP server (lưu ý: Godot Web Export không mở trực tiếp qua `file://`, phải chạy qua HTTP server cục bộ như `python -m http.server` hoặc `npm run dev`).
2. Dùng `browser` subagent hoặc `chrome-devtools` MCP:
   - Mở URL local ở kích thước Desktop (`1280x720`) và Mobile dọc/ngang (`390x844`).
   - Kiểm tra Console trình duyệt không có lỗi JS / WebAssembly / `SharedArrayBuffer`.
   - Bấm thử Start/Play và chụp ảnh màn hình gửi người dùng duyệt.

---

## 3. Kiểm tra bằng CLI không giao diện (Headless Smoke Test)
Khi không mở Editor hoặc chạy trước `git commit`:
- Dùng script `SceneTree` (`res://tests/test_runner.gd`) chạy lệnh:
  `godot --headless --path . --import`
  `godot --headless --path . --script res://tests/test_runner.gd`
- Luôn đảm bảo `test_runner.gd` trả exit code `1` nếu có lỗi (vì Godot mặc định trả `0` kể cả khi gặp `SCRIPT ERROR`).
