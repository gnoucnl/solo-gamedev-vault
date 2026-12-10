# QA Matrix — [Tên game] v[X.Y.Z]

> Điền trước mỗi lần phát hành. Mỗi ô pass/fail phải kèm bằng chứng (ảnh, log, link).

## 1. Ma trận nền tảng × độ phân giải

| Nền tảng | Độ phân giải | Input | Kết quả | Ghi chú |
| :--- | :--- | :--- | :--- | :--- |
| Windows | 1920×1080 | Keyboard + mouse | ⬜ | |
| Windows | 1280×720 | Keyboard + mouse | ⬜ | |
| Web (itch) | 1920×1080 | Keyboard + mouse | ⬜ | |
| Web (itch) | 390×844 | Touch | ⬜ | |
| Mobile | dọc/ngang | Touch | ⬜ | |
| Steam Deck | 1280×800 | Gamepad | ⬜ | |

Ký hiệu: ✅ pass · ❌ fail · ⬜ chưa test · N/A không áp dụng.

## 2. Luồng bắt buộc

- [ ] Boot → Main Menu → New Game → chơi → thắng/thua → chơi lại.
- [ ] Continue từ save cũ.
- [ ] Pause/Resume, alt-tab, mất focus.
- [ ] Settings thay đổi → restart vẫn giữ.
- [ ] Thoát giữa lúc chơi không hỏng save.
- [ ] Xóa save / new game hoạt động.

## 3. Hệ thống

- [ ] Audio: volume/mute, không clip, nhạc loop.
- [ ] Save: save/load, save hỏng, save cũ.
- [ ] Input: keyboard, gamepad, touch; rút/cắm controller.
- [ ] Localization: đổi ngôn ngữ, text không tràn.
- [ ] UI: 16:9, 21:9, 4:3, mobile; safe area.
- [ ] Performance: FPS ổn định ở cảnh nặng.

## 4. Bug log

| ID | Mức | Mô tả | Bước tái hiện | Trạng thái |
| :--- | :--- | :--- | :--- | :--- |
| B-001 | S1 | | | |
| B-002 | S2 | | | |

## 5. Kết luận

- S1 còn lại: ___
- S2 còn lại: ___
- Quyết định phát hành: ⬜ Go · ⬜ No-go · ⬜ Go kèm hotfix
