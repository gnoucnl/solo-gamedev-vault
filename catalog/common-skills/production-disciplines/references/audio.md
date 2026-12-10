# Audio Pipeline (SFX, Music, Mix)

## 1. Bus layout tối thiểu

```text
Master
├─ Music
├─ SFX
├─ UI
├─ Ambience
└─ Voice (nếu có)
```

- Music: -12 → -18 dBFS.
- SFX: -6 → -12 dBFS; UI nhẹ hơn SFX gameplay.
- Master: để headroom, true peak ≤ -1 dBFS; thêm limiter.
- Ducking: Music -6 dB khi Voice/UI quan trọng xuất hiện.

## 2. SFX

- Mỗi âm thanh lặp lại (bước chân, bắn, click) cần **3–5 biến thể** + random pitch ±5–10%.
- Không dùng cùng 1 file cho mọi trạng thái; phân biệt hit, miss, crit, death.
- Ưu tiên âm ngắn, ít im lặng đầu/cuối; cắt silence để giảm latency.
- Godot: `AudioStreamRandomizer`, `AudioStreamPlayer`, `AudioServer` bus layout.
- Unity: `AudioSource` + `AudioMixerGroup`, random clip array.
- Phaser: WebAudio, `sound.play({ volume, rate })`.

## 3. Nhạc & adaptive music

- Loop point phải khớp; test ít nhất 3 vòng loop.
- Adaptive: 2–4 stem/layer (explore, combat, boss) thay vì cắt bài đột ngột.
- Crossfade 0.5–2s; tránh im lặng khi chuyển state.
- Menu nhạc khác gameplay; volume mặc định không làm người chơi phải giảm ngay.

## 4. License

- Chỉ dùng CC0 / CC BY / commercial license có ghi nguồn.
- Không lấy nhạc từ YouTube/TikTok/Pinterest khi chưa có phép.
- Ghi vào `docs/ASSET_CREDITS.md`: tên, tác giả, URL, license, dùng ở đâu.
- Nhạc CC BY phải credit trong game hoặc file CREDITS kèm build.

## 5. Tool stack (0đ → chuyên nghiệp)

| Việc | Miễn phí | Khi cần nâng cấp |
| :--- | :--- | :--- |
| SFX retro/UI | **jsfxr / sfxr / Bfxr** (sinh 8-bit), **ChipTone** | Thuê pack SFX hoặc record thật |
| SFX chỉnh sửa | **Audacity** (cắt silence, normalize, fade) | Reaper (license $60, nhẹ) |
| Nhạc loop | **LMMS**, **Bosca Ceoil**, **BeepBox** | Thuê composer / mua pack |
| Nhạc/ambience có sẵn | **Free Music Archive (CC0/CC BY)**, **OpenGameArt**, **Pixabay** (đọc license từng file) | Artlist/Epidemic (trả phí) |
| Mix & master | Audacity + chain limiter | iZotope / FabFilter |
| Middleware | Không cần cho game nhỏ | **FMOD** (free < $200k doanh thu) hoặc **Wwise** (free < 500 assets) |

- **Quy tắc:** đừng bắt đầu bằng middleware. Chỉ thêm FMOD/Wwise khi có ≥ 3 trạng thái nhạc động, hàng trăm SFX, hoặc cần occlusion/reverb vùng.
- Mọi file nhạc/SFX phải qua **cùng một bước normalize** để không phải chỉnh volume từng cái trong engine.

## 6. Loudness & định dạng

| Loại | Loudness | True peak | Định dạng khuyến nghị |
| :--- | :--- | :--- | :--- |
| Music | -14 → -18 LUFS | ≤ -1 dBTP | `.ogg` (Vorbis) hoặc `.opus` |
| SFX ngắn | -12 → -16 LUFS | ≤ -1 dBTP | `.wav` (PCM 16-bit) khi dev, `.ogg` khi build |
| UI click | -18 → -22 LUFS | ≤ -1 dBTP | `.wav` ngắn (< 150ms) |
| Voice | -16 → -18 LUFS | ≤ -1 dBTP | `.ogg` mono |
| Ambience loop | -20 → -24 LUFS | ≤ -1 dBTP | `.ogg` |

- **Đừng normalize mọi thứ về 0 dBFS** — sẽ clip khi nhiều âm thanh chồng.
- Web: tổng dung lượng audio nên < 5–10 MB cho bản jam; dùng `.ogg`/`.opus`.
- Di động: tránh file > 1 MB cho SFX lặp; giải mã tốn CPU.
- Sample rate 44.1 kHz là đủ; 48 kHz nếu làm video/trailer.
- Đặt tên: `sfx_player_jump_01.ogg`, `music_level_forest_loop.ogg` — có prefix bus.

## 7. Checklist

- [ ] Có bus Music/SFX/UI/Ambience và volume slider hoạt động.
- [ ] Mute hoạt động, không bị reset khi chuyển scene.
- [ ] SFX lặp có biến thể, không bị "machine gun".
- [ ] Nhạc loop mượt, không click/pop.
- [ ] Không clip khi nhiều SFX cùng lúc.
- [ ] Đã test tai nghe + loa thường.
- [ ] License nhạc/SFX đã ghi.
