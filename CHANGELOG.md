# Changelog

All notable changes to the vault are documented here.

## [1.4.3] - 2026-12-10

### Added
- `catalog/common-skills/fix-discipline/`: skill quy trình sửa bug một lần cho đúng — đo/tái hiện trước khi sửa, một giả thuyết một fix, dừng sau 2 lần thất bại, cấm "fix chồng fix", bug fix phải có bằng chứng (test fail trên code cũ).
- `catalog/common-skills/session-handoff/`: skill bàn giao phiên sạch — guard ngữ cảnh dài, memory files `.agents/` (CURRENT_TASK/DECISIONS/IDEAS, không đề xuất lại điều đã bị từ chối), thứ tự nạp lại phiên mới, handoff khi đổi model/agent.
- `references/EXTERNAL_SOURCES.md`: danh sách repo/skill/MCP/bài học ngoài vault đã khảo sát (GitHub, Reddit, HN) kèm lý do giữ/bỏ — tra cứu trước khi khảo sát lại.
- 2 skill mới được `02-provision-project.ps1` copy vào `.agents/skills/` của mọi project (7 → 9 skill dùng chung).

### Changed
- `MASTER_ROUTER.md`, `LESSONS_LEARNED.md`: nối link tới `references/EXTERNAL_SOURCES.md` + 4 bài học hệ sinh thái AI/skill.
- `vaultVersion` lên `1.4.3` (provisioning, manifest, playbook Godot, bootstrap).
- `templates/mcp/mcp_config.template.json`: thêm 2 mục tùy chọn `godot_mcp_optional_community` (Coding-Solo/godot-mcp, build từ source) và `unity_mcp_optional` (CoplayDev/unity-mcp) kèm cảnh báo; `SETUP_AND_UPDATE_GUIDE.md` nối hướng dẫn.
- Provisioning thêm memory files `.agents/DECISIONS.md` + `.agents/IDEAS.md` (không ghi đè) phục vụ skill `session-handoff`.

## [1.4.2] - 2026-12-10

### Added
- `prompts/SKILL_PROMPTS.html`: nút **＋ Thêm công cụ khác** — tự định nghĩa công cụ (tên, tag, việc cần làm), lưu bằng `localStorage`, xuất hiện trong builder và thư viện; có nút xoá.

### Changed
- `prompts/SKILL_PROMPTS.html`: chuyển từ thư viện tĩnh sang **Prompt Builder** — nhập ngữ cảnh (gồm “Ngữ cảnh riêng” tự do), chọn nhóm (Core/2D/3D/Production/QA/Engine/Token/Tự thêm), chọn công cụ và prompt; prompt hiện ngay bên dưới với Copy và Tải `.md`. Thư viện đầy đủ giữ ở dưới, có tìm kiếm/lọc và khôi phục prompt gốc.
- `README.md`, `MASTER_ROUTER.md`, `QUICKSTART.md`, `SETUP_AND_UPDATE_GUIDE.md`: cập nhật mô tả luồng builder.
- `vaultVersion` lên `1.4.2` (provisioning, manifest, playbook Godot, bootstrap).

## [1.4.1] - 2026-12-10

### Added
- `prompts/SKILL_PROMPTS.html`: thư viện prompt offline cho 20 nhóm skill (37 prompt) — ô ngữ cảnh dùng chung (`[[GAME]]`, `[[ENGINE]]`, `[[DIM]]`, `[[PLATFORM]]`, `[[GENRE]]`, `[[FEATURE]]`), copy 1 click, tìm kiếm/lọc theo nhóm, lưu chỉnh sửa bằng `localStorage`, không gửi dữ liệu ra ngoài.
- `README.md`, `MASTER_ROUTER.md`, `QUICKSTART.md`: link tới thư viện prompt.

### Changed
- `vaultVersion` lên `1.4.1` (provisioning, manifest, playbook Godot, bootstrap).

## [1.4.0] - 2026-12-10

### Added
- `scripts/05-verify-vault.ps1`: kiểm tra version, link markdown nội bộ, frontmatter skill + reference, file nguồn provisioning, thứ tự prompt, `upstream/` bị track, file secret.
- `blender-scripts/validate_asset.py`: QA số học cho asset 3D (tris, material, texture, UV, non-manifold, scale/rotation chưa apply, origin, chiều cao, bone, collider `-col`); hỗ trợ `--input`, `--json`, `--strict`.
- `templates/docs/STYLE_BIBLE.md`: style bible 1 trang (tính từ, palette hex, silhouette, tỷ lệ mét, shader, ngân sách, quy tắc duyệt).
- `scripts/pseudo-localize.py` (copy vào `tools/i18n/pseudo_localize.py`): sinh pseudo-locale từ CSV/JSON/PO, giữ placeholder, báo cáo chuỗi dài.
- `templates/cicd/unity-ci.yml` (GameCI test + build) và `templates/cicd/phaser-ci.yml` (lint/test/build/deploy).
- `templates/release/STEAMWORKS_GODOT.md`: Steam init, achievement/stat, cloud save, Steam Deck, lỗi thường gặp.
- `QUICKSTART.md`: lộ trình 15 phút cho người mới.
- `.github/workflows/vault-check.yml`: CI kiểm tra vault, parse PowerShell/Python, smoke test pseudo-locale và provisioning 3 engine.
- Audio reference: tool stack 0đ, loudness target (LUFS/dBTP), định dạng theo nền tảng, khi nào cần FMOD/Wwise.
- UI/localization reference: mục 3b dùng `pseudo_localize.py` trước khi dịch thật.

### Changed
- `templates/godot/export_presets.cfg`: `vram_texture_compression/for_mobile=false` — Godot 4.7.2 báo "configuration errors" và không export Web nếu bật.
- `scripts/04-commit-vault.ps1`: tự chạy `05-verify-vault.ps1` trước khi commit (`-SkipVerify` để bỏ qua).
- `scripts/02-provision-project.ps1`: copy `STYLE_BIBLE.md`, `STEAMWORKS_GODOT.md` (trừ Phaser), `tools/i18n/`, CI theo engine; `vaultVersion` = `1.4.0`.
- `3d-asset-pipeline/SKILL.md` và `prompts/04-3d-art-pipeline.md`: thêm bước chạy `validate_asset.py` + `--python-exit-code 1`, gate theo báo cáo JSON.
- `README.md`, `MASTER_ROUTER.md`, `SETUP_AND_UPDATE_GUIDE.md`, `AI_AGENT_BOOTSTRAP.md`, `playbooks/PLAYBOOK_GODOT4.md`: cập nhật version 1.4.0, script/tool mới, kết quả kiểm chứng runtime.

### Verified
- Godot 4.7.2: import, `tests/test_runner.gd`, export Web (9 file ~40 MB) và Windows (~109 MB).
- Blender 5.2.5: `validate_asset.py`, `cleanup_and_export_glb.py`, `bake_high_to_low.py`.

## [1.3.0] - 2026-12-10

### Added
- `catalog/common-skills/3d-asset-pipeline/references/ai-3d-tools-2026.md`: chọn tool theo mục tiêu, bảng TRELLIS.2 / Hunyuan3D / Meshy / Tripo / Rodin, license, MCP for Blender 2.4.x, Blender 5.x.
- `catalog/common-skills/3d-asset-pipeline/references/art-direction-qa.md`: style bible, budget, QA checklist, lỗi thường gặp, Godot 4.7 notes.
- `templates/docs/ARCHITECTURE.md`: thêm mục Toolchain versions (Engine/Blender/AI 3D/MCP).

### Changed
- `3d-asset-pipeline/SKILL.md`: thêm mục "Đủ hay chưa?", decision tree theo asset, ngân sách boss/hero, retopo cho nhân vật, Blender 5.x notes, Godot 4.7 (AreaLight3D/HDR/MeshLibrary).
- `prompts/04-3d-art-pipeline.md`: bắt buộc chọn nguồn theo license/VRAM, QA gate, ghi tool version.
- `production-disciplines` references: thêm Godot 4.7 notes cho input, UI, performance.
- `vaultVersion` in `.agents/vault-manifest.json` is now `1.3.0`.

## [1.2.0] - 2026-12-10

### Added
- Master skill `catalog/common-skills/production-disciplines/` with 10 topic references: audio, save/settings, input/accessibility, UI/localization, performance, level/camera/feel, QA/analytics, release ops, marketing, legal.
- Prompts `08`–`15`: 2D art pipeline, audio pipeline, UI/save/settings/input, performance profiling, localization/accessibility, playtest/metrics, release/store, post-launch.
- Templates:
  - `templates/qa/`: `QA_MATRIX.md`, `PLAYTEST_PROTOCOL.md`, `PLAYTEST_FORM.md`.
  - `templates/marketing/`: `STORE_PAGE.md`, `PRESS_KIT.md`, `TRAILER_BEAT_SHEET.md`, `LAUNCH_PLAN.md`.
  - `templates/legal/`: `LEGAL_CHECKLIST.md`, `EULA_TEMPLATE.md`, `PRIVACY_POLICY_TEMPLATE.md`.
  - `templates/release/`: `STEAM_CHECKLIST.md`, `MOBILE_CHECKLIST.md`, `POST_LAUNCH.md`.
  - `templates/analytics/ANALYTICS_PLAN.md`.
  - `templates/docs/`: `ROADMAP.md`, `BACKLOG.md`, `ARCHITECTURE.md`.
- Provisioning copies `production-disciplines` for all engines and creates `docs/qa/`, `docs/marketing/`, `docs/legal/`, `docs/release/`, `docs/analytics/` without overwriting user files.

### Changed
- `vaultVersion` in `.agents/vault-manifest.json` is now `1.2.0`.
- Playbooks now load 7–8 skills (added `production-disciplines`, `qa-git-cicd` where missing).
- `MASTER_ROUTER.md`, `AI_AGENT_BOOTSTRAP.md`, `SETUP_AND_UPDATE_GUIDE.md` updated for the new prompts and docs.

## [1.1.0] - 2026-12-10

### Added
- Root `README.md`, `AGENTS.md`, `LICENSE`, `.gitignore`, `.aiignore`, `.cursorignore`.
- Godot skeleton templates: `project.godot`, `scenes/main.tscn`, `tests/test_runner.gd`, `export_presets.cfg`.
- `templates/agents/CURRENT_TASK.md` for small per-session context.
- `templates/release/RELEASE_CHECKLIST.md`, `templates/release/ASSET_CREDITS.md`.
- `templates/docs/CHANGELOG_TEMPLATE.md`.
- `scripts/00-fetch-upstream.ps1` and `scripts/04-commit-vault.ps1`.
- Provisioning now creates the Godot skeleton, `tests/`, `scenes/`, `assets/` and common docs.

### Fixed
- `templates/cicd/godot-ci-itch.yml`: added required `relative_project_path`, fixed headless test setup, fixed butler deploy paths and secrets condition.
- `templates/mcp/FALLBACK_CLOUD_FREE.md`: corrected prompt link `06` → `07`.
- `playbooks/PLAYBOOK_OTHER_ENGINE.md`: corrected router path to `router/references/routing-table.md`.
- `PLAYBOOK_GODOT4.md` skill list now matches the provisioning script (includes `qa-git-cicd`).

### Changed
- `vaultVersion` in `.agents/vault-manifest.json` is now `1.1.0`.
- `scripts/01-install-global-tools.ps1` is documented as a checker, not a full installer.
- `upstream/` is excluded from the vault Git repository; use `scripts/00-fetch-upstream.ps1`.
