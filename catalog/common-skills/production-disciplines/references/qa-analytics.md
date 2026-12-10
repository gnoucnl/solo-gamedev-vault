# QA, Playtest & Analytics

## 1. QA matrix tối thiểu

| Trục | Giá trị cần test |
| :--- | :--- |
| Nền tảng | Windows, Web (itch), Mobile nếu có |
| Độ phân giải | 1280×720, 1920×1080, 2560×1440, mobile dọc/ngang |
| Input | Keyboard, mouse, gamepad, touch |
| Ngôn ngữ | EN + ngôn ngữ chính; pseudo-localization |
| Save | Mới, cũ, hỏng, không có |
| Luồng | Menu → chơi → pause → thắng/thua → thoát |

- Mỗi ô: pass/fail + bằng chứng (ảnh/log).
- Ưu tiên smoke test trên **build sạch**, không chạy từ editor.

## 2. Phân loại bug

- **S1 Blocker:** crash, mất save, không qua màn, không mở game.
- **S2 Major:** sai cơ chế, kẹt tiến trình, lỗi hiển thị nặng.
- **S3 Minor:** lỗi hình ảnh nhỏ, text lệch, âm thanh nhỏ.
- **S4 Cosmetic:** typo, polish.

Quy tắc: không ship khi còn S1/S2 chưa có quyết định.

## 3. Playtest

- **5 người lạ** quan sát im lặng > 50 người nghĩ.
- Không hướng dẫn; ghi lại chỗ họ dừng, nhầm, bỏ cuộc.
- Hỏi: "Bạn nghĩ mục tiêu là gì?", "Chỗ nào khó chịu nhất?", "Có muốn chơi tiếp không?".
- Ghi video/ảnh + timestamp; không tranh luận khi họ chơi.
- Tổng hợp thành 3–5 vấn đề lớn, không sửa từng lời phàn nàn lẻ.

## 4. Analytics tối thiểu (nếu có)

- Chỉ thu thập khi cần và có privacy policy.
- Sự kiện: `game_start`, `level_start`, `level_complete`, `level_fail`, `quit`, `settings_changed`.
- Không thu thập dữ liệu cá nhân; ưu tiên aggregate/offline.
- Có opt-out rõ ràng.
- Đọc: tỉ lệ xong màn 1, điểm rơi nhiều nhất, thời gian phiên.

## 5. Crash report

- Godot: log + `OS.get_user_data_dir()`; Unity: `Application.logMessageReceived`.
- Ghi version, nền tảng, scene, stack trace.
- Có kênh gửi: file log, form, hoặc dịch vụ (Sentry/GameAnalytics) nếu đã khai báo.
- Không gửi dữ liệu nhạy cảm.

## 6. Checklist

- [ ] Có QA matrix và kết quả pass/fail.
- [ ] Có ít nhất 3–5 người ngoài chơi thử.
- [ ] S1/S2 đã xử lý hoặc chấp nhận có ghi chú.
- [ ] Analytics/crash tuân thủ privacy.
- [ ] Có kênh nhận bug sau phát hành.
