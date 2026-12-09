# Solo Game Dev Vault

Bộ khung **quy trình + skill + template** để làm game indie với AI agent (Antigravity, Cline, Continue, OpenCode...).

> **Đây không phải một project game.** Đây là kho tài nguyên dùng để tạo ra các project game riêng. Mỗi game mới sẽ được provision ra một thư mục riêng, có `AGENTS.md`, skill, GDD/spec, skeleton và CI/CD của nó.

- **Phiên bản:** `1.1.0`
- **Trạng thái:** đủ để bắt đầu prototype / vertical slice; xem [Phạm vi](#5-phạm-vi) để biết phần còn thiếu trước khi ship thương mại.
- **Engine hỗ trợ:** Godot 4 (mặc định), Unity 6, Phaser, engine khác.

---

## 1. Bắt đầu nhanh

### 1.1. Lấy upstream (chỉ lần đầu, hoặc sau khi clone vault)

```powershell
cd C:\Users\GnouC\.gemini\antigravity\scratch\solo-gamedev-vault
powershell -ExecutionPolicy Bypass -File .\scripts\00-fetch-upstream.ps1
```

`upstream/` chứa 2 repo nguồn mở và **không được track trong Git của vault**. Nếu thiếu, chạy script trên.

### 1.2. Kiểm tra công cụ

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\01-install-global-tools.ps1
```

Script này chủ yếu **kiểm tra** và in link cài đặt. Thêm `-InstallRTK` nếu muốn tự cài RTK (Rust Token Killer).

### 1.3. Tạo project game mới (0 token AI)

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\02-provision-project.ps1 `
  -ProjectPath "C:\Users\GnouC\.gemini\antigravity\scratch\ten-game-moi" `
  -Engine godot4 -Dimension 2d -Genre platformer
```

Sau đó mở thư mục game mới làm workspace và đọc `AGENTS.md` + `docs/GDD.md` của project đó.

### 1.4. Quy trình làm việc

1. `prompts/01-gdd-and-vertical-slice.md` → duyệt GDD.
2. `prompts/02-write-feature-spec.md` → duyệt spec.
3. `prompts/03-vibe-code-with-mcp.md` → AI code + test + screenshot.
4. `prompts/04-3d-art-pipeline.md` nếu có 3D.
5. `prompts/05-game-feel-tuning.md` khi cần chỉnh cảm giác.
6. `prompts/06-fix-bug-from-console.md` khi có bug.
7. `prompts/07-quota-handoff.md` trước khi mở phiên mới.

Chi tiết: [SETUP_AND_UPDATE_GUIDE.md](./SETUP_AND_UPDATE_GUIDE.md).

---

## 2. Cấu trúc

```text
solo-gamedev-vault/
├─ AGENTS.md                  # Quy tắc cho AI khi mở chính vault
├─ MASTER_ROUTER.md           # Điểm vào: chọn engine → chọn playbook
├─ playbooks/                 # Hướng dẫn cài đặt theo engine
├─ prompts/                   # Prompt thực chiến 01 → 07
├─ catalog/
│  ├─ common-skills/          # Skill dùng chung (architect, art, QA, caveman...)
│  └─ engine-packs/           # AGENTS.md + skill riêng từng engine
├─ templates/
│  ├─ docs/                   # GDD, CHANGELOG
│  ├─ specs/                  # Feature spec
│  ├─ godot/                  # Skeleton Godot: project.godot, scene, test, export presets
│  ├─ release/                # Release checklist, asset credits
│  ├─ agents/                 # CURRENT_TASK cho phiên AI
│  ├─ cicd/                   # GitHub Actions
│  ├─ gitignore/ gitattributes/
│  └─ mcp/                    # Cấu hình MCP tham khảo + fallback cloud free
├─ scripts/                   # 00 fetch upstream, 01 check tools, 02 provision, 03 update, 04 backup
├─ blender-scripts/           # bpy cleanup/bake/export
├─ upstream/                  # 2 repo nguồn mở (không track Git)
└─ LESSONS_LEARNED.md         # Kinh nghiệm tích lũy
```

---

## 3. Quy tắc tiết kiệm token

- Chỉ đọc **1 playbook** và **1–2 reference** đúng việc đang làm.
- **Không quét `upstream/`** (2.329 file, ~49 MB). Dùng `references/` đã copy sẵn.
- Mỗi phiên AI mới chỉ đọc: `AGENTS.md` + `.agents/CURRENT_TASK.md` + `docs/GDD.md` + spec hiện tại.
- Dùng `/caveman` khi muốn trả lời cực ngắn.
- 1 tính năng nhỏ = 1 phiên; xong thì `git commit`.
- Dùng `templates/mcp/FALLBACK_CLOUD_FREE.md` khi cạn quota.

---

## 4. Backup & version control

Vault đã được `git init`. Để backup:

```powershell
# Thêm remote một lần (thay URL bằng repo của bạn)
git remote add origin https://github.com/<user>/solo-gamedev-vault.git

# Commit + push mỗi khi sửa vault
powershell -ExecutionPolicy Bypass -File .\scripts\04-commit-vault.ps1 -Message "chore: update vault"
```

`upstream/` nằm trong `.gitignore`; dùng `scripts/00-fetch-upstream.ps1` để lấy lại.

---

## 5. Phạm vi

**Đã có:**
- Routing engine, agent-first rules, GDD/spec, 2D/3D asset pipeline.
- Visual QA qua MCP, Git checkpoint, CI/CD Godot → itch.io.
- Token discipline, fallback cloud free.
- Skeleton Godot chạy được: `project.godot`, scene, test runner, export presets.

**Chưa có (cần bổ sung trước khi ship thương mại):**
- Audio pipeline (mix, bus, ducking, license nhạc).
- Save/load, settings, input rebinding/gamepad.
- UI/UX accessibility, localization.
- Performance profiling, QA matrix, human playtest.
- Marketing/launch (Steam/itch page, trailer, capsule, press kit).
- Legal/business (EULA, privacy, asset credits, AI disclosure, age rating).
- CI/CD cho Unity/Phaser, hướng dẫn build mobile/Steam.

Xem mục "Còn thiếu" trong báo cáo audit gần nhất hoặc `LESSONS_LEARNED.md`.

---

## 6. License

Xem [LICENSE](./LICENSE). Các thành phần upstream giữ license gốc; xem [THIRD_PARTY_LICENSES.md](./THIRD_PARTY_LICENSES.md).
