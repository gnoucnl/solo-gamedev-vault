# UI/UX, Menu Flow & Localization

## 1. Menu flow tối thiểu

```text
Boot → Main Menu → Play → Pause → Settings
                  ├→ Continue / New Game / Load
                  └→ Game Over → Retry / Menu
```

- Mọi màn hình có đường quay lại; không dead-end.
- Pause phải hoạt động cả khi đang dialogue/cutscene.
- Confirm dialog cho hành động phá huỷ (delete save, quit).

## 2. UI layout

- Dùng anchor/container, không đặt toạ độ tuyệt đối.
- Safe area cho tai thỏ/notch; test 16:9, 21:9, 4:3, mobile dọc/ngang.
- Font size tối thiểu ~16px ở 1080p; subtitle lớn hơn.
- Focus navigation cho gamepad: thứ tự rõ, highlight mạnh, không kẹt.
- HUD chỉ hiện khi cần; tránh che gameplay.

## 3. Localization

- Không hardcode chuỗi; dùng key (`MENU_START`, `HUD_COINS`).
- File CSV/PO/JSON theo ngôn ngữ; giữ key ổn định.
- Font phải có glyph CJK/Cyrillic/tiếng Việt nếu cần; fallback font.
- Dự phòng text dài +30–50%; test tiếng Đức/Pháp/Tây Ban Nha.
- RTL (Ả Rập/Do Thái) nếu nhắm; layout phải mirror.
- Số/ngày/tiền tệ dùng locale.

### 3b. Sinh pseudo-locale tự động

```powershell
# Sinh locale giả (+40% độ dài, giữ nguyên {placeholder}) từ CSV/JSON/PO
python tools/i18n/pseudo_localize.py --in strings.csv --out qps.csv --expand 0.4

# Chỉ báo cáo chuỗi dài nhất + cảnh báo chuỗi dài bất thường
python tools/i18n/pseudo_localize.py --in strings.csv --check --max-ratio 0.5
```

- Chạy game ở locale `qps` rồi soi từng màn hình: text bị cắt, button phình, tooltip tràn.
- Sửa layout **trước khi** trả tiền dịch; đây là bước rẻ nhất.
- `--wrap "⟦{text}⟧"` giúp nhìn ra ngay chuỗi nào chưa được dịch.

## 4. Test

- [ ] Pseudo-localization: thay chữ bằng `[!!! Lorem !!!]` xem có tràn không.
- [ ] Chuyển ngôn ngữ trong game không crash.
- [ ] Font không bị tofu (ô vuông).
- [ ] Subtitle không che HUD.
- [ ] Menu điều hướng chỉ bằng gamepad.
- [ ] Tỉ lệ màn hình lạ không vỡ layout.

## 5. Engine notes (Godot 4.7+)
- **Control offset transforms**: animate button mà không phá container.
- **Landmark navigation** cho screen reader; đặt tên/role cho control.
- **VirtualJoystick** có sẵn cho mobile; test safe area và kích thước chạm.
- **`RichTextLabel` ảnh theo `em`** giúp icon co giãn theo font.
