# PLAYBOOK: GODOT 4.x (Khuyên dùng mặc định cho PC + Web + Mobile)

> **Dành cho AI Agent:** Khi người dùng chọn Godot 4 (hoặc chưa chọn engine với lộ trình 2D/3D, PC + Web trước, Mobile Android/iOS sau), làm theo đúng từng bước dưới đây để cài đặt vào dự án đích `<PROJECT_DIR>`.

---

## 1. Ràng buộc kỹ thuật bắt buộc cho lộ trình PC + Web + Mobile
1. **Ngôn ngữ bắt buộc là GDScript (strict typing):** Godot 4 C# hiện chưa hỗ trợ xuất Web (HTML5) chính thức. Dùng GDScript giúp xuất 100% sang PC, Web (Single-Threaded, mặc định từ Godot 4.3+ chạy mượt trên itch.io), Android và iOS từ cùng 1 bộ code.
2. **Renderer khuyên dùng:** Chọn **Compatibility** (nếu ưu tiên Web + Mobile nhẹ) hoặc **Mobile** (nếu ưu tiên 3D đẹp hơn và test kỹ trên Web).
3. **Agent-First Execution:** Mọi thao tác tạo scene (`.tscn`), thêm node, gắn script, chỉnh layer va chạm, nối signal, chạy game và chụp ảnh kiểm tra phải do AI thực hiện qua **`godot` MCP (`godot_catalog` + `godot_call`)** và **`blender` MCP**, người dùng chỉ duyệt kết quả.

---

## 2. Danh sách file cần copy/tạo trong `<PROJECT_DIR>` (chỉ nạp đúng 8 skill gốc!)

Để tiết kiệm token khởi động, **KHÔNG** copy cả 16 thư mục Godot vào `.agents/skills/`. Thay vào đó, copy từ Kho Tổng `<VAULT>`:

1. **`AGENTS.md`**: Copy từ `<VAULT>/catalog/engine-packs/godot4/AGENTS.md` vào `<PROJECT_DIR>/AGENTS.md`.
2. **`.agents/skills/`** (7–8 skill gọn nhẹ tùy 2D/3D):
   - Copy `<VAULT>/catalog/common-skills/gamedev-architect/` → `<PROJECT_DIR>/.agents/skills/gamedev-architect/`
   - Copy `<VAULT>/catalog/common-skills/3d-asset-pipeline/` → `<PROJECT_DIR>/.agents/skills/3d-asset-pipeline/` *(nếu game có 3D)*
   - Copy `<VAULT>/catalog/common-skills/2d-sprite-tilemap-pipeline/` → `<PROJECT_DIR>/.agents/skills/2d-sprite-tilemap-pipeline/` *(nếu game có 2D)*
   - Copy `<VAULT>/catalog/common-skills/visual-qa-playtest/` → `<PROJECT_DIR>/.agents/skills/visual-qa-playtest/`
   - Copy `<VAULT>/catalog/common-skills/qa-git-cicd/` → `<PROJECT_DIR>/.agents/skills/qa-git-cicd/` *(Git checkpoint, test runner, CI/CD)*
   - Copy `<VAULT>/catalog/common-skills/production-disciplines/` → `<PROJECT_DIR>/.agents/skills/production-disciplines/` *(audio, save, input, UI, performance, QA, release, marketing, legal — đọc references theo việc)*
   - Copy `<VAULT>/catalog/common-skills/caveman/` → `<PROJECT_DIR>/.agents/skills/caveman/`
   - Copy `<VAULT>/catalog/engine-packs/godot4/godot4-master/` → `<PROJECT_DIR>/.agents/skills/godot4-master/`
   - **Đồng bộ tham chiếu chi tiết từ `upstream/` vào `godot4-master/references/`** (chỉ đọc theo nhu cầu, không load upfront):
     - Copy các file `SKILL.md` cần thiết từ `<VAULT>/upstream/awesome-gamedev-agent-skills/skills/godot/<skill>/SKILL.md` thành `<PROJECT_DIR>/.agents/skills/godot4-master/references/<skill>.md`:
       - Luôn copy: `godot-gdscript`, `godot-nodes-scenes`, `godot-signals-groups`, `godot-resources`, `godot-physics`, `godot-ui-control`, `godot-audio`, `godot-shaders`, `godot-animation`, `godot-export`, `godot-gdscript-headless-testing`.
       - Nếu làm **2D**: thêm `godot-2d-movement`, `godot-tilemap`.
       - Nếu làm **3D**: thêm `godot-3d-essentials`.
       - Nếu có **Online/Co-op**: thêm `godot-multiplayer`.
     - Nếu người dùng chọn thể loại cụ thể (Platformer, Roguelike, RPG, FPS, Tower Defense, Card, Puzzle, Survival, Visual Novel), copy thêm **đúng 1 file** từ `<VAULT>/upstream/awesome-gamedev-agent-skills/skills/genres/<genre>/SKILL.md` vào `<PROJECT_DIR>/.agents/skills/gamedev-architect/references/genre-<genre>.md`.
3. **Thư mục `docs/`, `specs/`, `tests/`, `scenes/`, `assets/`, `tools/blender/`:**
   - Copy `<VAULT>/templates/docs/GDD_TEMPLATE.md` → `<PROJECT_DIR>/docs/GDD.md`
   - Copy `<VAULT>/templates/specs/FEATURE_SPEC_TEMPLATE.md` → `<PROJECT_DIR>/specs/_TEMPLATE.md`
   - Copy `<VAULT>/templates/godot/project.godot` → `<PROJECT_DIR>/project.godot` *(nếu chưa có)*
   - Copy `<VAULT>/templates/godot/scenes/main.tscn` → `<PROJECT_DIR>/scenes/main.tscn`
   - Copy `<VAULT>/templates/godot/tests/test_runner.gd` → `<PROJECT_DIR>/tests/test_runner.gd`
   - Copy `<VAULT>/templates/godot/export_presets.cfg` → `<PROJECT_DIR>/export_presets.cfg` *(preset `web` + `windows`)*
   - Copy `<VAULT>/templates/agents/CURRENT_TASK.md` → `<PROJECT_DIR>/.agents/CURRENT_TASK.md`
   - Copy `<VAULT>/templates/release/RELEASE_CHECKLIST.md` và `ASSET_CREDITS.md` → `<PROJECT_DIR>/docs/`
   - Copy `<VAULT>/templates/release/STEAM_CHECKLIST.md`, `MOBILE_CHECKLIST.md`, `POST_LAUNCH.md` → `<PROJECT_DIR>/docs/release/`
   - Copy `<VAULT>/templates/docs/CHANGELOG_TEMPLATE.md` → `<PROJECT_DIR>/docs/CHANGELOG.md`
   - Copy `<VAULT>/templates/docs/ROADMAP.md`, `BACKLOG.md`, `ARCHITECTURE.md` → `<PROJECT_DIR>/docs/`
   - Copy `<VAULT>/templates/qa/*` → `<PROJECT_DIR>/docs/qa/`
   - Copy `<VAULT>/templates/marketing/*` → `<PROJECT_DIR>/docs/marketing/`
   - Copy `<VAULT>/templates/legal/*` → `<PROJECT_DIR>/docs/legal/`
   - Copy `<VAULT>/templates/analytics/ANALYTICS_PLAN.md` → `<PROJECT_DIR>/docs/analytics/`
   - Nếu làm 3D, copy `<VAULT>/blender-scripts/*.py` → `<PROJECT_DIR>/tools/blender/`
4. **Git & CI/CD:**
   - Copy `<VAULT>/templates/gitignore/godot4.gitignore` → `<PROJECT_DIR>/.gitignore`
   - Copy `<VAULT>/templates/gitattributes/godot4.gitattributes` → `<PROJECT_DIR>/.gitattributes`
   - Copy `<VAULT>/templates/cicd/godot-ci-itch.yml` → `<PROJECT_DIR>/.github/workflows/godot-ci-itch.yml`
5. **Manifest phiên bản:** Tạo `<PROJECT_DIR>/.agents/vault-manifest.json` ghi `engine: "godot4"`, `mode: "2d/3d"`, `vaultVersion: "1.4.1"`.

---

## 3. Kiểm tra sau khi cài (Agent tự làm)
1. Kiểm tra skeleton đã có `project.godot`, `scenes/main.tscn`, `tests/test_runner.gd`, `export_presets.cfg`. Nếu thiếu, copy lại từ `<VAULT>/templates/godot/`.
   - `display/window/stretch/mode = "canvas_items"` (hoặc `"viewport"` cho Pixel Art), `aspect = "expand"` để tự thích nghi từ PC/Web sang màn hình Mobile sau này.
   - Nếu là **Pixel Art 2D**: đặt `rendering/textures/canvas_textures/default_texture_filter = 0` (`Nearest`).
   - Preset export phải tên `web` và `windows` để khớp CI (`exports/web`, `exports/windows`).
2. Chạy smoke test:
   `godot --headless --path . --import`
   `godot --headless --path . --script res://tests/test_runner.gd`
3. Chạy `git init` (nếu chưa là Git repo) và commit bản khung đầu tiên (`chore: initialize godot4 project from solo-gamedev-vault`).
4. Báo ngắn gọn cho người dùng và hỏi ý tưởng **Core Loop 30 giây** để điền `docs/GDD.md`.
