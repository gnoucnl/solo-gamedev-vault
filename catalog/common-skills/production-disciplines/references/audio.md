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

## 5. Checklist

- [ ] Có bus Music/SFX/UI/Ambience và volume slider hoạt động.
- [ ] Mute hoạt động, không bị reset khi chuyển scene.
- [ ] SFX lặp có biến thể, không bị "machine gun".
- [ ] Nhạc loop mượt, không click/pop.
- [ ] Không clip khi nhiều SFX cùng lúc.
- [ ] Đã test tai nghe + loa thường.
- [ ] License nhạc/SFX đã ghi.
