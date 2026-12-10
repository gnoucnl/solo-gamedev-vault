# LESSONS LEARNED — Sổ Tay Tiến Hóa Kho Tổng

Mỗi khi hoàn thành 1 tính năng khó, sửa được 1 lỗi "xương máu", hoặc tìm ra 1 prompt/mẹo 3D/2D giúp game đẹp hơn và ít tốn token hơn, hãy dùng `/learn` (hoặc bảo AI ghi 2–5 dòng súc tích vào đúng mục bên dưới).

> **Nguyên tắc:** Giữ mỗi bài học dưới 3 dòng (Vấn đề → Nguyên nhân → Quy tắc phòng tránh). Định kỳ chuyển những quy tắc quan trọng nhất vào `catalog/` hoặc `AGENTS.md` mẫu.

---

## 1. Godot 4 & GDScript
- *(Mẫu)* **Web Export C# bị chặn:** Luôn dùng GDScript cho dự án cần xuất Web (HTML5) + Mobile; bật chế độ Single-Threaded Export (mặc định từ Godot 4.3+) để chạy mượt trên itch.io không cần header COOP/COEP.
- *(Mẫu)* **Silent Failure (không báo lỗi nhưng không chạy):** Khi tạo Node bằng code/MCP, luôn kiểm tra đã `add_child()`, đã gán `CollisionShape2D/3D`, và đã gọi `move_and_slide()` chưa.

## 2. 3D Art & Blender MCP
- *(Mẫu)* **Đừng generate 3D ngay từ chữ:** Luôn duyệt ảnh concept 2D hoặc tìm asset CC0 (`Poly Pizza` / `Poly Haven` qua `search_assets`) trước; model AI sinh ra bắt buộc qua bước `Merge by Distance` → `Decimate/Remesh` → `Smart UV + Bake` → `look` nhiều góc → gắn hậu tố `-col` trước khi xuất `.glb`.
- *(Mẫu)* **Tiết kiệm token khi gọi `look`:** Đặt `max_size` vừa đủ (ví dụ 512–768px) khi AI tự kiểm tra nhiều góc, tránh nhét ảnh 2K–4K liên tục vào lịch sử chat.

## 3. 2D Art & UI
- *(Mẫu)* **Pixel Art bị mờ trong Godot:** Luôn đặt Default Texture Filter = `Nearest` trong Project Settings khi làm game Pixel Art.

## 4. Tiết kiệm Token & Quota
- *(Mẫu)* **Hạn mức Git LFS GitHub Free (10 GiB storage + 10 GiB bandwidth/tháng):** Không commit file build `.zip` hay file `.blend` nháp liên tục vào Git LFS; xuất release lên GitHub Releases.
- **Không để agent quét `upstream/`:** 2.329 file / ~49 MB. Luôn có `.aiignore` + `AGENTS.md` gốc; chỉ đọc file trong `references/` đã copy.

## 5. Vault, CI/CD & Phát hành
- **`firebelley/godot-export` bắt buộc có `relative_project_path`:** Thiếu input này thì job export fail ngay. Luôn chạy thử workflow bằng tag giả trước khi phát hành thật.
- **Tên preset quyết định thư mục export:** Action tạo `exports/<tên-preset>/`. Đặt tên `web` và `windows` (chữ thường) để khớp lệnh `butler push exports/web` / `exports/windows`.
- **Secrets không dùng trực tiếp trong `if:`:** Gán `BUTLER_API_KEY` qua `env:` rồi kiểm tra `[ -z "${BUTLER_API_KEY:-}" ]` trong `run:`.
- **Godot 4.7.2: `vram_texture_compression/for_mobile=true` làm export Web fail:** Lỗi chỉ hiện "configuration errors" rỗng. Đặt `false` trong preset Web; export Web/Windows đã test OK.
- **Export luôn tạo thư mục đích trước:** Godot báo "The given export path doesn't exist" nếu thư mục output chưa có; CI phải `mkdir -p`.
- **Blender headless trả exit 0 dù script lỗi:** Luôn thêm `--python-exit-code 1` để CI/agent bắt được thất bại thật.

## 6. Production Disciplines (Audio, Save, UI, QA)
- **Save không có `version` là nợ kỹ thuật:** Ngay từ save đầu tiên phải có `version` + hàm migrate; nếu không, mỗi lần đổi schema sẽ mất save người chơi.
- **Không hardcode chuỗi/UI:** Dùng key i18n từ đầu; chừa chỗ text dài +30–50% và test pseudo-localization trước khi dịch thật.
- **Không tối ưu theo cảm giác:** Ghi frame time/draw call/memory trước và sau; chỉ sửa khi có số đo.
- **Playtest 5 người lạ > 50 ý kiến đoán:** Quan sát im lặng, ghi chỗ dừng/bỏ cuộc, tổng hợp 3–5 vấn đề lớn.

## 7. 3D Asset & AI Tools
- **AI 3D chỉ tạo base mesh:** Luôn có bước retopo/UV/QA; không import thẳng vào game rồi coi là xong.
- **License free tier là bẫy:** Meshy free = CC BY, Tripo free = non-commercial, Hunyuan3D 2.1 loại trừ EU/UK/KR. Ghi license ngay khi tải asset.
- **Blender 5.x khác 4.x:** Test script `--background` trước khi batch; Blender 5.0 đổi FBX importer/color management, bỏ Collada.
- **Chọn tool theo asset:** CC0/procedural cho prop; TRELLIS.2/Meshy/Tripo cho base mesh; artist cho hero/cutscene.
- **Không duyệt asset bằng mắt:** `validate_asset.py` bắt được lỗi mà ảnh `look` không thấy (scale chưa apply, origin lệch sàn, texture 4K cho prop nhỏ).
- **glTF tách đỉnh theo normal/UV seam:** Đừng coi "100% non-manifold" là lỗi mesh; `validate_asset.py` merge theo vị trí trên bản sao trước khi đếm.

## 8. Hệ sinh thái AI & skill ngoài (khảo sát 2026-12)
- **Fork skill cùng tên:** `gamedev-skills/awesome-gamedev-agent-skills` (repo đang có trong `upstream/`) bị copy/đổi tên thành hàng chục repo "gamedev-agent-skills" — luôn đối chiếu repo gốc, đừng vendor bản fork.
- **Skill sinh code "xương máu" cần audit:** GodotPrompter (jame581/GodotPrompter) chứng minh giá trị của bước kiểm chứng: 2.338 claims đối chiếu source engine, 349 sai đã sửa; code example phải parse/compile thật trước khi tin.
- **MCP không auth là rủi ro mặc định:** Blender MCP (`ahujasid/mcp-for-blender`) mở socket localhost không mã hóa; Godot không có MCP chính thức, server cộng đồng hay port clash (8000) — chỉ bật theo project, kiểm tra version (tránh bản `npx` cũ trước vá security).
- **Nguồn tham khảo ngoài vault đã khảo sát:** `references/EXTERNAL_SOURCES.md` (đọc trước khi tìm repo mới, tránh khảo sát lại từ đầu).

---
*(Thêm bài học mới từ các dự án của bạn ở bên dưới dòng này)*
