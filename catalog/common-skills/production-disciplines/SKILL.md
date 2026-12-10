---
name: production-disciplines
description: >
  Solo-indie production layer for systems that are usually forgotten after the core loop:
  audio, save/settings, input/accessibility, UI/localization, performance, level/camera/game feel,
  QA/analytics, release ops, marketing and legal. Use after the core loop works, before vertical-slice
  polish, and before shipping. Read only the matching reference file.
---

# Production Disciplines (Solo Indie)

Lớp này bù phần **"làm xong và ship"** mà các skill gameplay không phủ. Không đọc hết references; chỉ mở đúng file khớp việc đang làm.

## Nguyên tắc vàng

1. **Đo trước khi tối ưu.** Không đoán bottleneck; ghi frame time/draw call/memory trước và sau.
2. **Mỗi hệ thống có acceptance criteria + test.** Không báo xong nếu chưa có bằng chứng (log, ảnh, test).
3. **Accessibility và privacy là mặc định, không phải tính năng thêm.**
4. **Không thêm hệ thống khi core loop chưa vui.** Vertical slice trước, meta sau.
5. **Một reference = một việc.** Mở 1–2 file, không nhồi cả bộ vào context.

## Bản đồ references

| Việc đang làm | Đọc file |
| :--- | :--- |
| SFX, nhạc, bus, mix, adaptive music, license nhạc | `references/audio.md` |
| Save/load, autosave, settings, migration | `references/save-settings.md` |
| Bàn phím/chuột/gamepad/touch, rebinding, accessibility | `references/input-accessibility.md` |
| Menu, HUD, focus navigation, i18n, font, RTL, safe area | `references/ui-localization.md` |
| FPS thấp, stutter, draw call, texture memory, load time | `references/performance.md` |
| Level layout, gating, soft-lock, camera, game feel | `references/level-camera-feel.md` |
| QA matrix, bug severity, playtest, analytics, crash report | `references/qa-analytics.md` |
| Build, versioning, Steam/itch/mobile, hotfix, post-launch | `references/release-ops.md` |
| Store page, capsule, trailer, press kit, wishlist, launch | `references/marketing.md` |
| EULA, privacy, asset license, AI disclosure, age rating | `references/legal.md` |

## Gates

- **Gate A — Core loop:** chơi được 30 giây, không lỗi console. Chưa cần audio/UI đẹp.
- **Gate B — Vertical slice:** menu → chơi → thắng/thua → chơi lại; có audio, save/settings, input đầy đủ; test PC + Web.
- **Gate C — Release candidate:** QA matrix pass, build sạch, store page + legal + backup xong.

## Liên kết

- Prompt: `prompts/08` → `prompts/15`.
- Template: `templates/qa/`, `templates/marketing/`, `templates/legal/`, `templates/release/`, `templates/docs/`, `templates/analytics/`.

## Quy tắc ghi bài học

Sau mỗi hệ thống, ghi 2–3 dòng vào `LESSONS_LEARNED.md`: vấn đề → nguyên nhân → quy tắc tránh. Nếu quy tắc đủ quan trọng, đưa vào `AGENTS.md` của project.
