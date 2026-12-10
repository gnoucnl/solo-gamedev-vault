# NGUỒN THAM KHẢO NGOÀI VAULT (khảo sát 2026-12-10)

> Danh sách repo/blog/cộng đồng đã khảo sát trên GitHub, Reddit (r/ClaudeAI, r/godot, r/aigamedev, r/ClaudeWorkflows) và Hacker News, đối chiếu với vault.
> **Chỉ là tham khảo — vault KHÔNG vendor tự động.** Muốn lấy nội dung: đọc thủ công, chọn lọc, viết lại theo format vault (`catalog/*/SKILL.md`), rồi chạy `scripts/05-verify-vault.ps1`.

## 1. Vault đã có sẵn — không cần lấy thêm

- **`gamedev-skills/awesome-gamedev-agent-skills`** (Apache-2.0, 79 skill + router, 12 engine): chính là repo nằm trong `upstream/`. Các repo "gamedev-agent-skills" tên tương tự trên web (Skyrant, minhhoit, zlc000190...) chỉ là bản fork/đổi tên — bỏ qua.
- **`caveman`** (Julian Lezcano): đã vendor trong `upstream/caveman`, dùng làm skill `caveman` trong `catalog/common-skills/`.

## 2.godot — GodotPrompter (`jame581/GodotPrompter`, MIT)

- 59 skill Godot 4.3–4.8 (GDScript + C#), chạy được OpenCode/Antigravity/Claude Code/Cursor/Codex.
- Giá trị nhất của repo này là **quy trình audit**: 2.338 claims đối chiếu source engine (349 chỗ sai đã sửa), mọi code example parse/compile thật trên Godot 4.7.2, skill ≤16KB tách `references/` theo progressive disclosure, có `token-budget.md`.
- Skill đáng chọn lọc nếu cần: `godot-code-review`, `godot-testing` (GUT/GdUnit4 + CI), `godot-debugging`, `godot-mentor`.
- Lưu ý: đã có bản đánh giá độc lập trên antigravityskills.com (2026-11-18) xác nhận con số audit; chưa tự kiểm chứng lại.

## 3. Thiết kế game — `bunhine0452/ai-game-designer` (MIT)

- 7 skill "senior designer": 26 genre playbook, simulator XP/economy/cost-curve (Python: `progression_curve.py`, `economy_sim.py`, `cost_curve.py`), `pixel_audit.py`, `palette_ramp.py`, `doc_lint.py`, design-review 12 lens + bắt buộc check dark pattern, `slop_audit.py`.
- Khớp bước duyệt GDD/spec của vault (prompt 01–02) mà vault hiện chỉ có template, chưa có checker số học.
- Liên quan: `AG-albino/automated-gdd` (ý tưởng GDD Markdown + JSON gameplay values đồng bộ, "scoped mechanic experiments") — còn mới, nên tham khảo ý tưởng hơn là lấy nguyên.

## 4. MCP engine/DCC (nếu muốn agent điều khiển trực tiếp)

- **Godot:** `Coding-Solo/godot-mcp` (MIT, ~6.5k⭐, phổ biến nhất — build từ source, tránh bản `npx` cũ trước bản vá security 4/2026); `hi-godot/godot-ai` (46 tools qua editor live, Godot 4.7+); `Godot4-Addons/godot-agent-kit` (MCP + QA playtest + lessons memory, repo rất mới). Không có MCP chính thức của Godot.
- **Unity:** `CoplayDev/unity-mcp` (MIT, ~15.6k⭐) — khớp `playbooks/PLAYBOOK_UNITY6.md`. `IvanMurzak/Unity-MCP` (Apache-2.0, ~4.6k⭐) cũng chạy được trong game đã build.
- **Blender:** `ahujasid/mcp-for-blender` (~33k⭐, MIT, đổi tên từ `blender-mcp`; socket localhost **không auth** — chỉ bật theo project cần dùng); `yi00it/blender-asset-mcp` (render → tự soi → fix → validate theo engine budget → export GLB, sát với `blender-scripts/validate_asset.py`).
- Vault đã có `.agents/mcp_config.template.json` (copy vào project khi provisioning) — xem thêm mục MCP trong `templates/mcp/mcp_config.template.json`.

## 5. Pixel art pipeline

- `Hoidya/pixel-game-animation-workflow` + `emreozogul/skills` (`pixel-pipeline`): cùng thẳng thắn — AI không vẽ pixel giỏi; chất lượng đến từ asset pack CC0 (Ninja Adventure), palette/scale lock, animation scaffolding (walk/idle/attack/hurt), export PNG+JSON vào Godot. Vault đã có `catalog/common-skills/2d-sprite-tilemap-pipeline` — dùng cái này để đối chiếu cách lock style consistency.
- `SpriteCook/skills` (MIT): skill cho dịch vụ AI sinh pixel art có trả phí — không cần cho workflow 0đ.

## 6. Bài học workflow (không cần tải — đọc rồi tự viết lại)

- **r/ClaudeAI "Which Claude Code skills are actually useful for a solo Unity project"** (2026-11) + bản tổng hợp trên r/ClaudeWorkflows: reviewer agents (plan critic, loophole scout, fresh-eyes không share context), worker rẻ tìm code/test, hook blocker "dừng sau 2 lần fix thất bại", guard cảnh báo session dài, quy trình Fix "đo lỗi trước → 1 fix → dừng sau 2 lần thử". Vault đã có một phần qua `production-disciplines`, `caveman`, `LESSONS_LEARNED.md`.
- `tariqrahiman/godot-agent-studio` (MIT): template Godot 4.7.2 có `tools/verify.py` chạy bot playtest headless + memory files PROGRESS/DECISIONS/LESSONS/IDEAS. Vault đã có `tests/test_runner.gd` + `LESSONS_LEARNED.md`; đáng tham khảo thêm **DECISIONS.md (những gì đã bị từ chối, không đề xuất lại)** vào `.agents/` của project.
- HN: **"Your Game Is A Harness"** — kylekukshtel.com (bài viết từ talk "How to engineer an AI harness for game development", 172 điểm): seeded RNG một nguồn duy nhất, screenshot + image diff (odiff) để agent tự đánh giá thay đổi, data tách khỏi code, command pattern, simulation tách blackbox, profiler xuất text (samply). Ý tưởng hay cho AGENTS.md của project game lớn, chưa áp dụng vào vault.

## 7. Không khuyến nghị (đã loại)

- AI playtest thương mại: modl.ai, nunu.ai, ManaMind, Razer QA Companion-AI — đắt, hướng studio có QA team; bot headless tự viết + `validate_asset.py` đủ cho solo dev.
- GDD generator xuất `.docx/.pdf/.pptx`: ityes22/game-design-document, dylanHulin/multimodal-game-architect, Aleix-Soler-manuel/gdd-generator — phục vụ pitch/nhà phát hành, không hợp quy trình markdown-first.
- Không liên quan workflow solo dev: GameBrain/battle.net/opgg MCP, `krafton-ai/a2z-gamespec-bench`, `shineli1984/agent-jam`, `Saudadeeee/gamedev-toolkit-mcp` (nhiều server GPL/vendored, phạm vi quá rộng).
- Mọi repo "gamedev-agent-skills" tên tương tự awesome-gamedev-agent-skills (fork/copy).

## Quy tắc khi dùng lại nguồn ngoài

1. Không nhồi skill vào `upstream/` — chỉ vendor có chọn lọc, viết lại theo format vault (frontmatter `name`/`description`, token budget, reference tách file).
2. Kiểm tra license (MIT/Apache/CC0 an toàn; GPL phải ghi rõ nguồn).
3. Ghi lại nguồn đã tham khảo vào mục 8 bên dưới (kèm ngày) để khỏi khảo sát lại.
4. Chạy `scripts/05-verify-vault.ps1` trước khi commit vault.

## 8. Nhật ký khảo sát

- 2026-12-10: khảo sát GitHub + Reddit + HN + trang tổng hợp MCP (Sagargupta16, ever-works, romainsimon, TensorBlock, best-of-mcp-servers, sprixen.com) → file này.