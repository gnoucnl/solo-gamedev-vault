# Save / Load & Settings

## 1. Save schema

```json
{
  "version": 3,
  "slot": 1,
  "saved_at": "2026-01-01T12:00:00Z",
  "progress": { "level": 4, "unlocked": ["dash"] },
  "player": { "hp": 100, "coins": 42 },
  "settings_ref": "settings.json"
}
```

- Luôn có `version` để migrate.
- Không lưu object runtime/Node reference; chỉ lưu ID và số.
- Tách **save game** khỏi **settings** (settings dùng chung mọi slot).

## 2. Ghi an toàn

1. Ghi ra file tạm (`save.tmp`).
2. Flush/close.
3. Rename/replace file chính (`save.json`).
4. Giữ 1 backup (`save.bak`) trước khi ghi.
5. Nếu file chính hỏng, thử backup rồi báo người chơi.

- Autosave: sau checkpoint/màn, không phải mỗi frame.
- Có manual save + continue + new game + delete slot.

## 3. Migration

- `migrate_v1_to_v2()`, `migrate_v2_to_v3()` chạy tuần tự.
- Test: save cũ → mở bản mới → không mất dữ liệu.
- Nếu không migrate được: giữ save cũ, tạo save mới, báo rõ.

## 4. Settings tối thiểu

- Audio: master/music/SFX/UI.
- Display: fullscreen/windowed, resolution, vsync, FPS cap.
- Input: rebinding, deadzone, invert Y (nếu 3D).
- Accessibility: text size, subtitles, screen shake, flash, colorblind.
- Language.
- Nút **Reset to defaults**.

## 5. Nền tảng

- Godot: `user://`, `FileAccess`, `ConfigFile`, `ResourceSaver` (cẩn thận resource lạ).
- Unity: `Application.persistentDataPath`, `JsonUtility`, `PlayerPrefs` chỉ cho setting nhỏ.
- Phaser: `localStorage` cho setting; IndexedDB nếu save lớn.

## 6. Checklist

- [ ] Save/load sau khi tắt game đột ngột.
- [ ] Save hỏng/không tồn tại không crash game.
- [ ] Save cũ migrate được.
- [ ] Settings lưu qua lần chạy sau.
- [ ] Có reset settings.
- [ ] Không lưu dữ liệu nhạy cảm/không cần thiết.
