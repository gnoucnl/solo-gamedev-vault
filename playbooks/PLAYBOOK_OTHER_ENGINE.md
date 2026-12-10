# PLAYBOOK: CÁC ENGINE KHÁC (Three.js, PixiJS, Unreal, Bevy, Pygame, LÖVE, Defold...)

> **Dành cho AI Agent:** Dùng khi người dùng muốn thử nghiệm một engine nằm ngoài 3 lựa chọn chính (Godot 4, Unity 6, Phaser).

---

## Quy trình trích lọc từ `upstream/awesome-gamedev-agent-skills`

1. Đọc **DUY NHẤT** file `<VAULT>/upstream/awesome-gamedev-agent-skills/router/references/routing-table.md` để lấy danh sách chính xác các thư mục skill khớp với engine người dùng chọn (ví dụ: `web-engines/threejs-*`, `unreal/*`, `other-engines/pygame-core`, `other-engines/bevy-ecs`, `other-engines/love2d-core`...).
2. Tạo 1 skill gom tổng hợp duy nhất tại `<PROJECT_DIR>/.agents/skills/<engine>-master/SKILL.md`, copy phần nội dung cần thiết vào `<engine>-master/references/` (Progressive Disclosure — tuyệt đối không copy rời rạc 10–15 thư mục vào `.agents/skills/`).
3. Copy thêm 6 skill chung từ `<VAULT>/catalog/common-skills/`:
   - `gamedev-architect/`
   - `visual-qa-playtest/`
   - `qa-git-cicd/`
   - `production-disciplines/` (audio, save, input, UI, performance, QA, release, marketing, legal)
   - `caveman/`
   - `3d-asset-pipeline/` (nếu 3D) hoặc `2d-sprite-tilemap-pipeline/` (nếu 2D).
4. Tạo `<PROJECT_DIR>/AGENTS.md` ghi rõ:
   - Tên Engine + Phiên bản đang dùng (dùng Context7 kiểm tra API).
   - Quy tắc Agent-First (AI tự chạy test/build/screenshot trước khi trình người dùng duyệt).
   - Quy tắc Git Checkpoint và kiến trúc module nhỏ (<300 dòng/file).
5. Copy `docs/GDD_TEMPLATE.md`, `specs/FEATURE_SPEC_TEMPLATE.md`, `templates/agents/CURRENT_TASK.md`, docs production (`templates/qa/`, `templates/marketing/`, `templates/legal/`, `templates/release/`, `templates/analytics/`, `templates/docs/ROADMAP.md`/`BACKLOG.md`/`ARCHITECTURE.md`) và tạo `.gitignore` phù hợp với engine đó.
