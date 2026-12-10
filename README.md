# Solo Game Dev Vault

Bộ khung **quy trình + skill + template** để làm game indie với AI agent (Antigravity, Cline, Continue, OpenCode...).

> **Đây không phải một project game.** Đây là kho tài nguyên dùng để tạo ra các project game riêng. Mỗi game mới sẽ được provision ra một thư mục riêng, có `AGENTS.md`, skill, GDD/spec, skeleton và CI/CD của nó.

- **Phiên bản:** `1.4.3`
- **Trạng thái:** đủ để prototype, vertical slice và tiến tới phát hành thương mại nhỏ; xem [Phạm vi](#5-phạm-vi).
- **Engine hỗ trợ:** Godot 4 (mặc định), Unity 6, Phaser, engine khác.

---

## 1. Bắt đầu nhanh

> **Mới hoàn toàn?** Đọc [`QUICKSTART.md`](./QUICKSTART.md) trước — lộ trình 15 phút từ cài đặt đến project chạy được.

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

### 1.3b. Kiểm tra vault trước khi commit

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\05-verify-vault.ps1
```

Bắt lệch version, link gãy, skill thiếu frontmatter/reference, thiếu file nguồn provisioning.
`04-commit-vault.ps1` tự chạy bước này trước khi commit.

### 1.4. Quy trình làm việc

> **Cần tạo prompt nhanh?** Mở [`prompts/SKILL_PROMPTS.html`](./prompts/SKILL_PROMPTS.html) — nhập ngữ cảnh (kể cả ngữ cảnh riêng), chọn nhóm/công cụ, prompt hiện ngay bên dưới để copy; có thể thêm công cụ tự định nghĩa.

1. `prompts/01-gdd-and-vertical-slice.md` → duyệt GDD.
2. `prompts/02-write-feature-spec.md` → duyệt spec.
3. `prompts/03-vibe-code-with-mcp.md` → AI code + test + screenshot.
4. `prompts/04-3d-art-pipeline.md` hoặc `08-2d-art-pipeline.md` → asset.
5. `prompts/05-game-feel-tuning.md` khi cần chỉnh cảm giác.
6. `prompts/09-audio-pipeline.md`, `10-ui-save-settings-input.md`, `12-localization-accessibility.md` → hệ thống production.
7. `prompts/11-performance-profiling.md` trước khi phát hành.
8. `prompts/13-playtest-and-metrics.md` → QA/playtest.
9. `prompts/14-release-and-store.md` → store/launch.
10. `prompts/15-post-launch.md` → hotfix/hậu launch.
11. `prompts/06-fix-bug-from-console.md` khi có bug; `07-quota-handoff.md` trước phiên mới.

Chi tiết: [SETUP_AND_UPDATE_GUIDE.md](./SETUP_AND_UPDATE_GUIDE.md).

---

## 2. Cấu trúc

```text
solo-gamedev-vault/
├─ AGENTS.md                  # Quy tắc cho AI khi mở chính vault
├─ MASTER_ROUTER.md           # Điểm vào: chọn engine → chọn playbook
├─ playbooks/                 # Hướng dẫn cài đặt theo engine
├─ prompts/                   # Prompt thực chiến 01 → 15 + SKILL_PROMPTS.html (Prompt Builder)
├─ catalog/
│  ├─ common-skills/          # Skill dùng chung (architect, art, QA, production-disciplines, caveman...)
│  └─ engine-packs/           # AGENTS.md + skill riêng từng engine
├─ templates/
│  ├─ docs/                   # GDD, CHANGELOG, ROADMAP, BACKLOG, ARCHITECTURE, STYLE_BIBLE
│  ├─ specs/                  # Feature spec
│  ├─ godot/                  # Skeleton Godot: project.godot, scene, test, export presets
│  ├─ qa/                     # QA matrix, playtest protocol/form
│  ├─ marketing/              # Store page, press kit, trailer, launch plan
│  ├─ legal/                  # Legal checklist, EULA, privacy policy
│  ├─ release/                # Release/Steam/Steamworks/Mobile/Post-launch checklist
│  ├─ analytics/              # Analytics plan
│  ├─ agents/                 # CURRENT_TASK cho phiên AI
│  ├─ cicd/                   # GitHub Actions: Godot, Unity, Phaser
│  ├─ gitignore/ gitattributes/
│  └─ mcp/                    # Cấu hình MCP tham khảo + fallback cloud free
├─ scripts/                   # 00 fetch, 01 check tools, 02 provision, 03 update, 04 backup, 05 verify, pseudo-localize
├─ blender-scripts/           # bpy cleanup/bake/export + validate_asset (QA asset)
├─ .github/workflows/         # CI kiểm tra chính vault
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
- Production disciplines: audio, save/settings, input/accessibility, UI/localization, performance, level/camera/feel, QA/analytics, release ops, marketing, legal.
- Visual QA qua MCP, Git checkpoint, CI/CD Godot → itch.io.
- Token discipline, fallback cloud free.
- Skeleton Godot chạy được: `project.godot`, scene, test runner, export presets.
- 3D asset pipeline nâng cấp: style bible, poly/texture budget, QA checklist, license matrix, Blender 5.x, TRELLIS.2/Hunyuan3D/Meshy/Tripo.
- Template QA, playtest, store page, press kit, trailer, launch plan, legal/EULA/privacy, Steam/mobile/post-launch, analytics.
- Prompt 08–15 cho toàn bộ vòng đời từ asset đến hậu launch.
- `scripts/05-verify-vault.ps1` + CI riêng cho vault (version, link, frontmatter, provisioning, secret).
- 3D QA tự động: `blender-scripts/validate_asset.py` (tris, material, texture, UV, normal, origin, collider `-col`).
- CI cho cả 3 engine: Godot → itch.io, Unity (GameCI test + build), Phaser (build + deploy).
- `tools/i18n/pseudo_localize.py`: sinh pseudo-locale + báo cáo chuỗi dài trước khi dịch thật.
- `docs/release/STEAMWORKS_GODOT.md`: achievement, cloud save, Steam Deck, checklist tích hợp.
- Audio: tool stack 0đ, loudness target, định dạng theo nền tảng.

**Đã kiểm chứng runtime (2026-12):**
- Godot **4.7.2**: import project, chạy `tests/test_runner.gd`, mở scene headless — OK.
- Godot **4.7.2**: export **Web** (9 file, ~40 MB) và **Windows** (~109 MB) từ preset `web`/`windows` — OK.
- Blender **5.2.5**: `validate_asset.py`, `cleanup_and_export_glb.py` (decimate → GLB + `-col`), `bake_high_to_low.py` (albedo + normal PNG) — OK.
- **Prompt Builder HTML**: 20 skill/37 prompt, ngữ cảnh riêng, thêm/xoá công cụ tự định nghĩa, copy prompt — OK (test trong trình duyệt).
- **Vault 1.4.3**: 11 skill frontmatter hợp lệ, 2 skill mới (`fix-discipline`, `session-handoff`) + memory files `DECISIONS.md`/`IDEAS.md` provisioning OK — `05-verify-vault.ps1` PASS 15/0/0.

**Còn cần bạn tự làm / kiểm chứng:**
- Cài **export templates** đúng version Godot trên máy/CI (script không tự cài).
- Test trên thiết bị thật (Steam Deck, mobile) trước khi phát hành.
- Điền nội dung thật cho store/legal/analytics/STYLE_BIBLE; template chỉ là khung.
- Chạy 1 micro-game end-to-end để phát hiện prompt/template chưa khớp thực tế.

Xem mục "Còn thiếu" trong báo cáo audit gần nhất hoặc `LESSONS_LEARNED.md`.

---

## 6. License

Xem [LICENSE](./LICENSE). Các thành phần upstream giữ license gốc; xem [THIRD_PARTY_LICENSES.md](./THIRD_PARTY_LICENSES.md).
