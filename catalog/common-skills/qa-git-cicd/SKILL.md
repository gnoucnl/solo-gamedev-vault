---
name: qa-git-cicd
description: >
  Git checkpoints, Git LFS free-tier quota protection (10 GiB limit), headless test runners,
  and automated GitHub Actions build + itch.io Butler deployment. Use when setting up version
  control, writing unit tests, or shipping builds.
---

# QA, Git Checkpoint & CI/CD 0đ Skill

## 1. Luật Git Checkpoint (Cứu sinh cho Vibe Coding)
- Mỗi lần hoàn thành **1 tính năng nhỏ đã qua test**, nhắc người dùng hoặc tự chạy:
  `git status` → `git add ...` → `git commit -m "feat: ..."`
- Tuyệt đối không code liền 4–5 tính năng mới khi chưa commit tính năng cũ. Nếu AI sửa sai dây chuyền, quay về commit sạch gần nhất bằng `git checkout` / `git restore`.

## 2. Bảo vệ hạn mức Git LFS miễn phí trên GitHub (10 GiB Storage & 10 GiB Bandwidth/tháng)
- **KHÔNG** đưa thư mục `.godot/`, `Library/`, `Temp/`, `exports/`, `build/`, file `.zip` hay file `.blend1`/`.blend2` vào Git.
- **KHÔNG** đẩy bản build game lên Git/LFS — hãy đăng file nén phát hành lên **GitHub Releases** hoặc dùng **Butler** đẩy thẳng lên **itch.io**.
- Với file `.blend` / `.psd` / `.wav` nặng: chỉ commit khi đã chốt, tránh commit 20 bản nháp 100MB liên tục khiến Git LFS lưu tất cả lịch sử và đốt sạch 10 GiB.

## 3. Tự động Build & Đẩy lên itch.io (GitHub Actions + Butler)
1. Trong Godot Editor (hoặc `godot` MCP `manage_export_presets`), tạo file `export_presets.cfg` với preset tên `"Windows Desktop"` và `"Web"` (bật Single-Threaded cho Web để chạy được trên itch.io không cần header đặc biệt; giữ `.godot/export_credentials.cfg` ngoài Git).
2. Trên itch.io: vào Account Settings → API Keys → tạo key cho Butler.
3. Trên GitHub Repo: vào Settings → Secrets and variables → Actions → thêm secret tên `BUTLER_API_KEY`.
4. Sửa `ITCH_USER` và `ITCH_GAME` trong `.github/workflows/godot-ci-itch.yml`. Khi tag `git tag v0.1.0 && git push --tags`, GitHub Actions tự build và đẩy lên itch.io.
