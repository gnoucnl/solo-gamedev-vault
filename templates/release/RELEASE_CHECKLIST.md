# Release Checklist — [Tên game] v[X.Y.Z]

> Dùng trước mỗi lần phát hành (itch.io, Steam, mobile). Mỗi mục phải có bằng chứng: ảnh, log, hoặc link.

## 1. Build

- [ ] `project.godot` / version đã tăng đúng.
- [ ] `export_presets.cfg` có preset `web` và `windows` (hoặc preset mobile tương ứng).
- [ ] Export Windows + Web không lỗi.
- [ ] Chạy thử bản build trên máy sạch (không có Godot Editor).
- [ ] Kiểm tra dung lượng build và thời gian load lần đầu.
- [ ] Không có file `.pdb`, `.map`, `.blend1`, log debug trong bản phát hành.

## 2. QA

- [ ] Menu → chơi → thắng/thua → chơi lại hoạt động.
- [ ] Không có lỗi console/runtime trong 10 phút chơi liên tục.
- [ ] Test độ phân giải: 1280×720, 1920×1080, 390×844 (mobile web).
- [ ] Test bàn phím + chuột; nếu có gamepad/touch thì test riêng.
- [ ] Test pause, resume, alt-tab, mất focus.
- [ ] Test save/load (nếu có) sau khi tắt game đột ngột.
- [ ] Kiểm tra âm lượng, mute, nhạc/SFX không bị clip.

## 3. Store page

- [ ] Tên game, mô tả ngắn, mô tả dài, tag đúng.
- [ ] Capsule/cover/icon đúng kích thước store.
- [ ] Trailer hoặc GIF gameplay.
- [ ] Screenshot ít nhất 4–6 ảnh.
- [ ] Link itch.io/Steam hoạt động.
- [ ] Giá và khu vực phát hành đã chọn.

## 4. Legal & credits

- [ ] `docs/ASSET_CREDITS.md` đã điền đủ asset, license, tác giả.
- [ ] Có EULA/privacy policy nếu thu thập dữ liệu.
- [ ] Khai báo nội dung do AI tạo nếu store yêu cầu.
- [ ] Kiểm tra trademark/tên game không trùng.
- [ ] Có age rating/content warning nếu cần.

## 5. Backup & phát hành

- [ ] `git status` sạch, đã commit + tag `vX.Y.Z`.
- [ ] Đã push commit/tag lên remote.
- [ ] Build đã upload lên itch.io/Steam.
- [ ] Có bản backup build offline.
- [ ] Đã thông báo người chơi/devlog.

## 6. Sau phát hành

- [ ] Theo dõi crash report/feedback 24–48h.
- [ ] Có kênh nhận bug (Discord/email/itch comments).
- [ ] Lên kế hoạch hotfix nếu có lỗi nghiêm trọng.
- [ ] Ghi bài học vào `LESSONS_LEARNED.md`.
