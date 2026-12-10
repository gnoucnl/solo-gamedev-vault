# Changelog

All notable changes to the vault are documented here.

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
