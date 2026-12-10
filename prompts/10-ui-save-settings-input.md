# Prompt 10: UI, Save/Settings & Input

Dùng khi cần menu, HUD, save/load, settings hoặc remap:

```text
Đọc lần lượt `production-disciplines/references/ui-localization.md`, `save-settings.md`, `input-accessibility.md` (chỉ phần liên quan).
Engine: [Godot 4 / Unity 6 / Phaser].

Yêu cầu:
1. Vẽ luồng menu tối thiểu: Boot → Main → Play → Pause → Settings → Game Over, có đường quay lại.
2. Tạo save schema có `version`, ghi an toàn (tmp → replace, giữ backup), autosave ở checkpoint.
3. Tạo settings: audio, display, input, accessibility, language; có Reset to defaults.
4. Input chỉ đọc action, hỗ trợ keyboard + gamepad (+ touch nếu mobile); lưu rebinding.
5. UI dùng anchor/container, test 16:9 và mobile; focus navigation bằng gamepad.
6. Không hardcode chuỗi; dùng key i18n và chừa chỗ text dài +30–50%.
7. Viết test/kiểm tra: save hỏng, save cũ, mất focus, đổi ngôn ngữ.
8. Báo rõ file đã tạo/sửa và cách tôi kiểm tra trong 5 phút.
```
