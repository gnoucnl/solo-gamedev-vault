# MASTER ROUTER — Kho Tổng Solo Game Dev Studio (Zero-Cost & Agent-First)

> **Quy tắc bắt buộc cho AI Agent:**
> 1. **KHÔNG tự động quét hoặc đọc toàn bộ thư mục `upstream/`** — đó là kho lưu trữ nguồn mở gốc, rất lớn và dễ gây tràn token. Chỉ đọc đúng các file được chỉ định trong Playbook tương ứng.
> 2. **Agent-First Vibe Coding:** Người dùng đóng vai trò **Giám đốc Sáng tạo & Duyệt sản phẩm (Creative Director & Reviewer)**. AI Agent chịu trách nhiệm tự thực hiện toàn bộ thao tác kỹ thuật (viết code, chạy `godot` MCP / `blender` MCP / CLI, chạy test, chụp ảnh `look` hoặc `game_screenshot`) rồi trình bày kết quả gọn gàng để người dùng duyệt. Không đẩy việc bấm GUI cho người dùng trừ các bước thuộc hệ điều hành/bảo mật (cắm điện thoại test USB, nhập API key).
> 3. **Dùng Context7 trước khi đoán API:** Khi cần cú pháp mới của Godot 4, Unity 6, Phaser hoặc thư viện ngoài, tra cứu bằng Context7 MCP hoặc `lookup_godot_api` (`godot` MCP) trước khi viết code.

---

## Bước 1: Xác định Engine & Nền tảng của dự án

Hỏi (nếu người dùng chưa nói rõ) hoặc nhận diện từ thư mục dự án hiện tại:

| Điều kiện / Lựa chọn | Dấu hiệu nhận biết dự án | Playbook cần mở (CHỈ đọc 1 file phù hợp) |
| :--- | :--- | :--- |
| **Godot 4.x (Mặc định khuyên dùng)** — 2D/3D, PC + Web + Mobile | Chưa chọn engine, hoặc có `project.godot` | [PLAYBOOK_GODOT4.md](./playbooks/PLAYBOOK_GODOT4.md) |
| **Unity 6** — 3D nặng / Mobile chuyên sâu / Console | Người dùng chốt Unity, hoặc có `Assets/` + `ProjectSettings/` | [PLAYBOOK_UNITY6.md](./playbooks/PLAYBOOK_UNITY6.md) |
| **Phaser** — Game Web 2D thuần JS/TS tốc độ cao | Người dùng chốt Phaser/Web, hoặc `package.json` có `phaser` | [PLAYBOOK_PHASER.md](./playbooks/PLAYBOOK_PHASER.md) |
| **Engine khác** (Unreal, Three.js, PixiJS, Bevy, LÖVE, Pygame...) | Các engine còn lại | [PLAYBOOK_OTHER_ENGINE.md](./playbooks/PLAYBOOK_OTHER_ENGINE.md) |

---

## Bước 2: Quy tắc tiết kiệm Token khi khởi tạo dự án

* **Chuẩn bị upstream (chỉ lần đầu):** Nếu `upstream/` chưa có, chạy `scripts/00-fetch-upstream.ps1` (clone 2 repo nguồn mở). `upstream/` không được track trong Git của vault.
* **Ưu tiên Script 0-token:** Nếu người dùng đang ở trên Windows PowerShell và chưa khởi tạo dự án, có thể chạy `scripts/02-provision-project.ps1` để copy khung chuẩn trong 1 giây mà không tốn token AI. Script tạo sẵn `AGENTS.md`, skill, GDD/spec, skeleton Godot, `CURRENT_TASK.md`, docs release và CI/CD.
* **Nếu AI tự cài vào dự án có sẵn:** Đọc đúng **1 file Playbook** ở bảng trên, copy đúng phần được chỉ định (tối đa 7–8 thư mục skill gọn nhẹ vào `.agents/skills/` của dự án, dùng `references/` để ẩn chi tiết nặng).
* **Không cài trùng với Global:**
  * Đã có sẵn global trên Antigravity: `Context7`, `using-unity` (33 skill Unity), `godot` MCP, `blender` MCP, `gemini-api`.
  * Nếu bật `caveman` ở dự án thì không cài thêm bản trùng ở global.

---

## Bước 3: Tra cứu nhanh tài nguyên trong Kho Tổng

* **Quy tắc dành cho AI khi mở chính vault:** `AGENTS.md` (đọc trước, không quét `upstream/`).
* **Hướng dẫn sử dụng & cập nhật cho người mới:** `SETUP_AND_UPDATE_GUIDE.md`
* **15 phút đầu tiên:** `QUICKSTART.md`
* **Kiểm tra vault trước khi commit:** `scripts/05-verify-vault.ps1` (version, link, frontmatter, provisioning, secret)
* **QA asset 3D tự động:** `blender-scripts/validate_asset.py` (tris/texture/UV/normal/origin/collider)
* **Pseudo-localization:** `scripts/pseudo-localize.py` (phát hiện UI tràn trước khi dịch thật)
* **Bộ Prompt mẫu thực chiến (GDD → Spec → MCP → Art/Audio → Feel → UI/Save → Performance → Localization → QA → Release → Post-launch):** `prompts/` (01–15)
* **Prompt Builder theo từng skill (offline, ngữ cảnh riêng, công cụ tự thêm, copy ngay):** `prompts/SKILL_PROMPTS.html` (20 nhóm skill, 37 prompt)
* **Production disciplines (audio, save, input, UI, performance, level/camera, QA, release, marketing, legal):** `catalog/common-skills/production-disciplines/`
* **Template QA / marketing / legal / release / analytics:** `templates/qa/`, `templates/marketing/`, `templates/legal/`, `templates/release/`, `templates/analytics/`
* **Kinh nghiệm tích lũy qua các dự án:** `LESSONS_LEARNED.md`
* **Cấu hình AI Cloud Free dự phòng khi hết Quota:** `templates/mcp/FALLBACK_CLOUD_FREE.md`
* **Backup vault:** `scripts/04-commit-vault.ps1` (commit + push nếu có remote).
* **Nguồn tham khảo ngoài vault (skill/MCP/bài học đã khảo sát, chưa vendor):** `references/EXTERNAL_SOURCES.md`
