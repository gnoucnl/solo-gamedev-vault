# Input, Gamepad, Touch & Accessibility

## 1. Input architecture

- Gameplay chỉ đọc **action** (`move_left`, `jump`, `attack`), không đọc phím cứng.
- Godot: `InputMap` + `Input.get_vector`; Unity: New Input System; Phaser: key/pointer mapping.
- Deadzone cần chỉnh: 0.15–0.25 cho stick; cho phép chỉnh trong settings.
- Rebinding: lưu action → binding, kiểm tra trùng phím, có nút reset.
- Hiển thị glyph đúng thiết bị (keyboard/gamepad/touch).

## 2. Thiết bị

- Keyboard: WASD + arrow, hỗ trợ AZERTY/QWERTY.
- Gamepad: Xbox/PlayStation, nút back/pause, rumble (tuỳ chọn).
- Touch: virtual joystick + button, vùng chạm lớn hơn visual, tránh góc màn hình.
- Mobile: nút back Android không thoát đột ngột; pause khi mất focus.

## 3. Accessibility tối thiểu

- Remap toàn bộ phím/controller.
- Toggle thay vì hold cho hành động quan trọng (nếu phù hợp).
- Colorblind-safe palette; không dùng màu làm tín hiệu duy nhất.
- Subtitle + size + background; caption cho âm thanh quan trọng.
- Tắt screen shake/flash/zoom; giảm hiệu ứng.
- Difficulty/assist options; không khoá nội dung sau kỹ năng.
- Text scaling; UI không vỡ ở 125–150%.

## 4. Test

- [ ] Chơi bằng keyboard only.
- [ ] Chơi bằng gamepad only.
- [ ] Chơi bằng touch only (nếu mobile/web mobile).
- [ ] Rút/cắm controller giữa chừng không crash.
- [ ] Alt-tab / mất focus / pause hoạt động.
- [ ] Remap rồi restart vẫn giữ.
- [ ] Không có action nào bị kẹt khi giữ nhiều phím.

## 5. Engine notes (Godot 4.7+)

- **`VirtualJoystick`** có sẵn (Fixed/Dynamic/Following) — không cần add-on; cấu hình theme và deadzone.
- **Gyro/accelerometer** cho controller/mobile nếu game hỗ trợ; luôn có fallback.
- **Landmark navigation** cho screen reader; kiểm tra thứ tự focus.
- Test lại sau khi đổi `InputMap` vì hành vi có thể khác giữa Godot 4.6 và 4.7.
