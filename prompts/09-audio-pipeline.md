# Prompt 09: Audio Pipeline (SFX, Nhạc, Mix)

Dùng khi game đã có gameplay nhưng thiếu âm thanh hoặc âm thanh rối:

```text
Đọc `production-disciplines/references/audio.md`. Tôi cần bổ sung audio cho: [game/level/tính năng].
Engine: [Godot 4 / Unity 6 / Phaser]. Nền tảng: [PC / Web / Mobile].

Hãy thực hiện:
1. Đề xuất bus layout (Master/Music/SFX/UI/Ambience) và mức dB mặc định; chờ tôi duyệt.
2. Liệt kê danh sách SFX cần có cho core loop, kèm mô tả ngắn và tần suất phát.
3. Ưu tiên nguồn CC0/CC BY; nếu tôi cung cấp file, kiểm tra định dạng và cắt silence.
4. Cấu hình random pitch/volume cho SFX lặp; thêm biến thể để tránh "machine gun".
5. Cài volume slider + mute, lưu vào settings; kiểm tra không clip khi nhiều SFX.
6. Ghi license từng file vào `docs/ASSET_CREDITS.md`.
7. Báo cách tôi test bằng tai nghe và loa thường.
```
