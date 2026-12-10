# HƯỚNG DẪN SỬ DỤNG KHO TỔNG SOLO GAME STUDIO (Từ con số 0 — 100% Free)

Chào mừng bạn đến với **Kho Tổng (`solo-gamedev-vault`)**! Bộ khung này được thiết kế để **AI Agent làm toàn bộ phần kỹ thuật** (viết code, tạo scene Godot, dọn mô hình 3D trong Blender, tự chạy game kiểm tra & chụp ảnh), còn **bạn đóng vai Giám đốc Sáng tạo: đưa ý tưởng và duyệt kết quả**.

---

## Phần 1: Kiểm tra & cài đặt 1 lần trên Windows (Không lặp lại ở các game sau)

> **Mới clone Kho Tổng từ Git?** Chạy `powershell -ExecutionPolicy Bypass -File .\scripts\00-fetch-upstream.ps1` để lấy 2 repo nguồn mở vào `upstream/` (thư mục này không được track trong Git của vault).

1. **Kiểm tra công cụ hiện có:** Mở PowerShell tại thư mục Kho Tổng và chạy:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\scripts\01-install-global-tools.ps1
   ```
   *(Thêm cờ `-InstallRTK` nếu bạn muốn tự động tải **RTK - Rust Token Killer** để nén log terminal tiết kiệm 60%–90% token).*
2. **Cài phần mềm miễn phí cần thiết:**
   * **Godot Engine 4.x (bản Standard — GDScript):** Cài bản thường (KHÔNG chọn bản .NET/C# nếu muốn xuất game Web HTML5).
   * **Blender (4.x+):** Cài bản miễn phí để `blender` MCP chạy tự động hóa 3D.
   * **App bổ trợ 0đ (cài khi cần):** Pixelorama (vẽ pixel), LDtk (map 2D), Blockbench (low-poly nhanh), Audacity (âm thanh), AccuRIG (auto-rig nhân vật 3D).
   * **Thêm đường dẫn vào Windows PATH:** Đảm bảo chạy được `godot --version` và `blender --version` trong terminal nếu cần AI chạy headless.
3. **Các công cụ Antigravity bạn đã sẵn sàng:**
   * **Context7** (tra cứu tài liệu code mới nhất).
   * **`godot` MCP** (162 lệnh điều khiển trực tiếp Godot, chạy game, chụp screenshot).
   * **`blender` MCP** (`execute_blender_code`, `look`, `search_assets` Poly Pizza/Poly Haven/Sketchfab).
   * **`using-unity`** (33 skill Unity nếu sau này chọn Unity 6).

---

## Phần 2: Cách tạo 1 Dự án Game mới trong 5 giây (Tiết kiệm 0 Token!)

Mỗi khi bắt đầu làm 1 game mới, **KHÔNG mở Kho Tổng làm nơi code game**. Hãy tạo dự án riêng theo 1 trong 2 cách:

### Cách 1 (Khuyên dùng — Tốn 0 Token AI): Chạy script
```powershell
cd C:\Users\GnouC\.gemini\antigravity\scratch\solo-gamedev-vault
powershell -ExecutionPolicy Bypass -File .\scripts\02-provision-project.ps1 -ProjectPath "C:\Users\GnouC\.gemini\antigravity\scratch\ten-game-moi" -Engine godot4 -Dimension both
```
*(Đổi `-Dimension` thành `2d` hoặc `3d` hoặc `both`; có thể thêm `-Genre platformer` / `roguelike` / `rpg`...; hoặc đổi `-Engine` thành `unity6` / `phaser`).*

Sau đó mở thư mục `ten-game-moi` làm **Workspace** trong Antigravity.

Script tạo sẵn: `AGENTS.md`, 7–8 skill, `docs/GDD.md`, `docs/STYLE_BIBLE.md`, `specs/_TEMPLATE.md`, `.agents/CURRENT_TASK.md`, docs production (`docs/qa/`, `docs/marketing/`, `docs/legal/`, `docs/release/`, `docs/analytics/`), `tools/i18n/pseudo_localize.py`, CI theo engine (`.github/workflows/`), và với Godot là skeleton chạy được: `project.godot`, `scenes/main.tscn`, `tests/test_runner.gd`, `export_presets.cfg`, `assets/`.

`.agents/mcp_config.template.json` chỉ là **mẫu tham khảo**; hãy merge các mục cần dùng vào cấu hình MCP thực tế của Antigravity/Cline/Continue, đừng dùng trực tiếp. Mẫu có sẵn 2 lựa chọn không bắt buộc: `godot_mcp_optional_community` (Coding-Solo/godot-mcp — agent tự chạy game headless, đọc log; build từ source, tránh bản `npx` cũ) và `unity_mcp_optional` (CoplayDev/unity-mcp — chỉ khi làm Unity). Chi tiết + cảnh báo port clash/không auth: [`references/EXTERNAL_SOURCES.md`](./references/EXTERNAL_SOURCES.md) mục 4.

### Cách 2: Copy folder / Nhờ AI cài hộ
Nếu muốn AI tự làm toàn bộ, mở thư mục dự án mới và gửi câu lệnh mẫu trong file [`AI_AGENT_BOOTSTRAP.md`](./AI_AGENT_BOOTSTRAP.md).

---

## Phần 3: Quy trình Vibe Coding chuẩn (AI làm — Bạn duyệt)

Mở thư mục game mới của bạn và đi đúng 5 bước sau cho từng tính năng. Trước mỗi phiên, mở `.agents/CURRENT_TASK.md` để AI biết đang làm gì mà không phải quét cả repo:

> **Muốn tạo prompt nhanh theo từng skill?** Mở [`prompts/SKILL_PROMPTS.html`](./prompts/SKILL_PROMPTS.html): nhập ngữ cảnh (có ô ngữ cảnh riêng), chọn nhóm/công cụ, prompt hiện ngay bên dưới để copy.

1. **Khóa Ý Tưởng & Vertical Slice:** Dùng mẫu `prompts/01-gdd-and-vertical-slice.md` → AI điền `docs/GDD.md` (1 trang) → **Bạn duyệt**.
2. **Viết Spec ngắn trước khi code:** Dùng `prompts/02-write-feature-spec.md` → AI tạo `specs/<tinh-nang>.md` → **Bạn duyệt**.
3. **Mở Chat mới để AI tự làm trọn vẹn:** Dùng `prompts/03-vibe-code-with-mcp.md` → AI tự code GDScript + dùng `godot` MCP dựng scene + tự chạy game chụp ảnh `game_screenshot` → **Bạn xem ảnh/chơi thử và duyệt**.
4. **Tạo 3D Art đẹp bằng Quy trình 5 Tầng:** Dùng `prompts/04-3d-art-pipeline.md` (hoặc `08-2d-art-pipeline.md` cho 2D) → AI chốt concept 2D + `docs/STYLE_BIBLE.md` → lấy asset CC0 (Poly Pizza/Poly Haven/Quaternius) hoặc chọn AI 3D theo license/VRAM (TRELLIS.2 MIT cần ~24GB; Meshy/Tripo có low-poly/rig nhưng free tier không dùng thương mại; Hunyuan3D 2.1 loại trừ EU/UK/KR) → tự dọn lưới, giảm poly, gắn collider `-col` bằng Blender Python → chạy `tools/blender/validate_asset.py` để QA số học (tris/texture/UV/normal/origin) + gọi `look` tự soi nhiều góc rồi trình bạn duyệt!
5. **Chốt Checkpoint & Tinh chỉnh:** Cứ 1 tính năng chạy ổn là `git commit`. Nếu cảm giác điều khiển chưa sướng, dùng `prompts/05-game-feel-tuning.md`.
6. **Hoàn thiện hệ thống production:**
   - `prompts/09-audio-pipeline.md` — SFX/nhạc/mix/license.
   - `prompts/10-ui-save-settings-input.md` — menu, save, settings, gamepad/rebinding.
   - `prompts/12-localization-accessibility.md` — đa ngôn ngữ, accessibility.
7. **Đo & tối ưu:** `prompts/11-performance-profiling.md` — đo baseline trước/sau, không đoán.
8. **QA & playtest:** `prompts/13-playtest-and-metrics.md` + `docs/qa/QA_MATRIX.md` → sửa S1/S2 trước khi tính là xong.
9. **Phát hành:** `prompts/14-release-and-store.md` + `docs/release/STEAM_CHECKLIST.md` / `MOBILE_CHECKLIST.md` + `docs/marketing/LAUNCH_PLAN.md`.
10. **Hậu launch:** `prompts/15-post-launch.md` + `docs/release/POST_LAUNCH.md` → hotfix, phản hồi, bài học.

---

## Phần 4: Bí kíp sống còn giữ Quota Cloud & Xử lý khi cạn Quota

1. **1 tính năng nhỏ = 1 cuộc trò chuyện mới.** Không dùng 1 khung chat kéo dài suốt nhiều ngày.
2. **Dùng đúng Model theo độ khó:** Sửa chữ UI / chỉnh số `@export` nhỏ → dùng model nhẹ (**Flash**); thiết kế kiến trúc / debug khó → dùng model mạnh.
3. **Bật chế độ Caveman khi code hàng loạt:** Nhắn `/caveman` (hoặc *"bật caveman mode"*) để AI bỏ câu chào dài dòng, tiết kiệm 50%–75% token trả lời. Nhắn `"stop caveman"` bất cứ lúc nào để AI giải thích đầy đủ cho người mới.
4. **Cắt vòng lặp sửa lỗi:** Nếu AI tự sửa đi sửa lại quá 2–3 lần vẫn lỗi, **dừng lại ngay** (`git restore` hoặc dùng `prompts/06-fix-bug-from-console.md`).
5. **Khi cạn Quota Antigravity:** Chạy `prompts/07-quota-handoff.md` để xuất file `.agents/HANDOFF.md`, rồi chuyển sang VS Code + Cline/Continue dùng key miễn phí của **Google AI Studio / Groq / OpenRouter** (chi tiết trong `templates/mcp/FALLBACK_CLOUD_FREE.md`).

---

## Phần 5: Lộ trình 3 game đầu tay cho người từ con số 0 (Khuyên dùng)
Đừng làm game mơ ước quá to ngay tuần đầu. Hãy dùng hệ thống này hoàn thành nhanh 3 bước:
1. **Game #1 (1 tuần) — Micro-Game 2D 1 màn** (VD: Né thiên thạch / Platformer 1 màn): Làm quen cách AI dựng Scene, test qua MCP, Git commit và xuất thử lên Web itch.io.
2. **Game #2 (2–4 tuần) — Game 2D hoàn chỉnh** (VD: Top-down Shooter / Roguelike nhẹ): Làm quen Shader 2D, âm thanh Bfxr/BeepBox, UI thích nghi nhiều màn hình.
3. **Game #3 — Game 3D Stylized hoặc Mobile:** Áp dụng quy trình 3D 5 tầng (Blender `bpy` + Toon Shader Godot), bật Touch/Virtual Joystick test trên Android *(lưu ý: muốn đóng gói `.ipa` cho iOS ở bước cuối sẽ cần macOS + Xcode)*.

---

## Phần 6: Cập nhật, backup & Nâng cấp Kho Tổng về sau
* Để cập nhật skill mới nhất từ cộng đồng GitHub:
  ```powershell
  powershell -ExecutionPolicy Bypass -File .\scripts\03-update-vault.ps1
  ```
* Để backup vault (commit + push nếu đã có remote):
  ```powershell
  powershell -ExecutionPolicy Bypass -File .\scripts\04-commit-vault.ps1 -Message "chore: update vault"
  ```
  Script tự chạy `05-verify-vault.ps1` trước khi commit (bỏ qua bằng `-SkipVerify` chỉ khi đang sửa dở).
  Nếu chưa có remote: `git remote add origin <URL>` rồi `git push -u origin main`.
* Kiểm tra sức khỏe vault bất cứ lúc nào:
  ```powershell
  powershell -ExecutionPolicy Bypass -File .\scripts\05-verify-vault.ps1
  ```
  Bắt: version lệch, link markdown gãy, skill thiếu frontmatter/reference, file nguồn provisioning không tồn tại, `upstream/` bị track, file secret.
* Để lưu kinh nghiệm sửa lỗi từ các game bạn đã làm về Kho Tổng: dùng `/learn` hoặc ghi 2–3 dòng vào [`LESSONS_LEARNED.md`](./LESSONS_LEARNED.md).
