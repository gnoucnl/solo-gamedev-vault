# PLAYBOOK: PHASER (2D Web Game Vibe Coding Siêu Tốc)

> **Dành cho AI Agent:** Dùng khi người dùng muốn làm game **2D chạy trực tiếp trên trình duyệt (Web / itch.io HTML5 / mini-game)** với tốc độ Vibe Coding tối đa (100% TypeScript/JavaScript, không nặng editor GUI).

---

## 1. Tại sao Phaser cực mạnh cho Vibe Coding?
* Toàn bộ dự án chỉ là code TypeScript + file JSON + ảnh/âm thanh. AI đọc 100% mã nguồn mà không bị "điểm mù" của các file scene nhị phân.
* **Tự động Test & Duyệt bằng mắt:** Antigravity có sẵn **`browser` subagent** và **`chrome-devtools`** MCP + **`modern-web-guidance`** skill — AI có thể tự bật dev server (`npm run dev`), tự mở game trên trình duyệt, bấm thử phím/chuột, bắt console error và chụp screenshot cho người dùng duyệt!

---

## 2. Danh sách file cần copy/tạo trong `<PROJECT_DIR>`

1. **`AGENTS.md`**: Copy từ `<VAULT>/catalog/engine-packs/phaser-web/AGENTS.md` vào `<PROJECT_DIR>/AGENTS.md`.
2. **`.agents/skills/`**:
   - `<VAULT>/catalog/common-skills/gamedev-architect/`
   - `<VAULT>/catalog/common-skills/2d-sprite-tilemap-pipeline/`
   - `<VAULT>/catalog/common-skills/visual-qa-playtest/`
   - `<VAULT>/catalog/common-skills/qa-git-cicd/`
   - `<VAULT>/catalog/common-skills/production-disciplines/` (audio, save, input, UI, performance, QA, release, marketing, legal)
   - `<VAULT>/catalog/common-skills/caveman/`
   - `<VAULT>/catalog/engine-packs/phaser-web/phaser-master/` (kèm các file tham chiếu copy từ `<VAULT>/upstream/awesome-gamedev-agent-skills/skills/web-engines/phaser-core/SKILL.md` và `phaser-arcade-physics/SKILL.md` vào `references/`).
3. **Templates & Git:**
   - Copy `<VAULT>/templates/docs/GDD_TEMPLATE.md` → `<PROJECT_DIR>/docs/GDD.md`
   - Copy `<VAULT>/templates/specs/FEATURE_SPEC_TEMPLATE.md` → `<PROJECT_DIR>/specs/_TEMPLATE.md`
   - Copy `<VAULT>/templates/agents/CURRENT_TASK.md` → `<PROJECT_DIR>/.agents/CURRENT_TASK.md`
   - Copy `<VAULT>/templates/release/RELEASE_CHECKLIST.md` và `ASSET_CREDITS.md` → `<PROJECT_DIR>/docs/`
   - Copy `<VAULT>/templates/release/STEAM_CHECKLIST.md`, `MOBILE_CHECKLIST.md`, `POST_LAUNCH.md` → `<PROJECT_DIR>/docs/release/`
   - Copy `<VAULT>/templates/docs/CHANGELOG_TEMPLATE.md` → `<PROJECT_DIR>/docs/CHANGELOG.md`
   - Copy `<VAULT>/templates/docs/ROADMAP.md`, `BACKLOG.md`, `ARCHITECTURE.md` → `<PROJECT_DIR>/docs/`
   - Copy `<VAULT>/templates/qa/*` → `<PROJECT_DIR>/docs/qa/`
   - Copy `<VAULT>/templates/marketing/*` → `<PROJECT_DIR>/docs/marketing/`
   - Copy `<VAULT>/templates/legal/*` → `<PROJECT_DIR>/docs/legal/`
   - Copy `<VAULT>/templates/analytics/ANALYTICS_PLAN.md` → `<PROJECT_DIR>/docs/analytics/`
   - Copy `<VAULT>/templates/gitignore/phaser.gitignore` → `<PROJECT_DIR>/.gitignore`

---

## 3. Lưu ý khi muốn đưa game Phaser lên Mobile sau này
* Game Phaser xuất ra là HTML5 nên chạy sẵn trên trình duyệt Mobile (cần bật `Scale.FIT` / `Scale.ENVELOP` và hỗ trợ sự kiện chạm `pointerdown` / Virtual Joystick).
* Nếu muốn đóng gói thành app cài đặt Android/iOS từ code Phaser, cần bọc qua **Capacitor** (miễn phí, MIT), nhưng nếu ngay từ đầu mục tiêu vừa PC vừa 3D vừa Mobile native mượt mà, hãy ưu tiên **Godot 4**.
