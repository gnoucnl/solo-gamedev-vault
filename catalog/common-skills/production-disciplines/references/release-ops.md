# Release Ops (Build, Steam, itch.io, Mobile, Hotfix)

## 1. Versioning

- Dùng **SemVer**: `MAJOR.MINOR.PATCH` (ví dụ `1.2.0`).
- Tag Git `v1.2.0` khớp version trong game và store.
- Ghi `docs/CHANGELOG.md` theo mục Added/Changed/Fixed/Removed.
- Build phải tái lập được: commit hash + version + ngày.

## 2. Build pipeline

- Một lệnh export ra build sạch; không build tay từ editor nếu có thể.
- Godot: `godot --headless --export-release "windows" build/windows/game.exe`.
- Unity: build profile/CI; Phaser: `npm run build` + nén.
- Kiểm tra build trên máy không cài engine.
- Không đưa file debug, `.pdb`, source map, `.blend1` vào bản phát hành.

## 3. itch.io

- Trang game: cover, screenshot, GIF, mô tả ngắn.
- Upload đúng kênh: Windows/Web; đặt giá hoặc free/donation.
- Web build: test trong iframe, âm thanh cần tương tác đầu tiên.
- Dùng `butler` để upload nhanh và versioned.
- Ghi rõ yêu cầu hệ thống.

## 4. Steam

- Steamworks: app ID, depot, build upload qua `steamcmd`.
- Store page cần: capsule (nhiều kích thước), trailer, mô tả, tag, system requirements.
- Chuẩn bị **build review** trước ngày ra mắt (thường ≥ 2 tuần).
- Wishlist page nên mở sớm (3–6 tháng trước launch).
- Kiểm tra Steam Deck: Proton, độ phân giải 1280×800, điều khiển.
- Có EULA/privacy nếu thu thập dữ liệu.

## 5. Mobile

- Android: keystore, AAB, target SDK, quyền tối thiểu.
- iOS: provisioning profile, App Store Connect, privacy manifest.
- Test trên thiết bị thật: tai thỏ, safe area, nút back.
- Kích thước tải xuống, pin, nhiệt độ.

## 6. Hotfix

- Nhánh `hotfix/x.y.z` từ tag phát hành.
- Sửa tối thiểu, test lại smoke + save cũ.
- Tăng PATCH, phát hành, ghi changelog.
- Không đổi save schema trong hotfix nếu không có migration.

## 7. Sau phát hành

- Theo dõi crash/feedback 24–72h.
- Trả lời đánh giá/ticket trong 1–3 ngày.
- Ghi bài học vào `LESSONS_LEARNED.md`.
- Lên kế hoạch patch nhỏ thay vì dồn cả năm.

## 8. Checklist

- [ ] Version khớp game/store/tag.
- [ ] Build sạch, test trên máy lạ.
- [ ] Trang store + ảnh + trailer đủ.
- [ ] Legal/privacy/credits xong.
- [ ] Có backup build offline.
- [ ] Có kênh hỗ trợ và kế hoạch hotfix.
