# PLAYBOOK: UNITY 6 (Personal Free Tier)

> **Dành cho AI Agent:** Chỉ dùng Playbook này khi người dùng **chủ động chọn Unity 6** (ví dụ game 3D nặng, tích hợp SDK mobile chuyên sâu, hoặc nhắm Console sau này).

---

## 1. Tận dụng Plugin có sẵn — TUYỆT ĐỐI KHÔNG CÀI TRÙNG!
* Trên Antigravity của người dùng **đã cài sẵn plugin chính chủ Unity (`using-unity`)** gồm **33 skill chuyên sâu** (`new-unity-project`, `craft-game-floors`, `unity-cli`, `unity-pipeline`, `create-ui`, `configure-2d-pixel-perfect`, `optimize-web`, `urp-postprocessing`...).
* **Quy tắc tiết kiệm Token:** KHÔNG copy các thư mục skill từ `upstream/awesome-gamedev-agent-skills/skills/unity/` vào `.agents/skills/` của dự án nếu `using-unity` đã phủ sóng, tránh nạp trùng gây rối và tốn token! Chỉ tham khảo thêm các skill discipline chung hoặc genre nếu `using-unity` không có.

---

## 2. Danh sách file cần copy/tạo trong `<PROJECT_DIR>`

1. **`AGENTS.md`**: Copy từ `<VAULT>/catalog/engine-packs/unity6/AGENTS.md` vào `<PROJECT_DIR>/AGENTS.md` (áp đặt kiến trúc SOAP ScriptableObject + Modular FSM + tách logic C# khỏi MonoBehaviour).
2. **`.agents/skills/`** (chỉ giữ phần bổ sung mà `using-unity` chưa có):
   - `<VAULT>/catalog/common-skills/gamedev-architect/`
   - `<VAULT>/catalog/common-skills/3d-asset-pipeline/` (nếu làm 3D)
   - `<VAULT>/catalog/common-skills/2d-sprite-tilemap-pipeline/` (nếu làm 2D)
   - `<VAULT>/catalog/common-skills/visual-qa-playtest/`
   - `<VAULT>/catalog/common-skills/qa-git-cicd/`
   - `<VAULT>/catalog/common-skills/production-disciplines/` (audio, save, input, UI, performance, QA, release, marketing, legal)
   - `<VAULT>/catalog/common-skills/caveman/`
   - *(Lưu ý trong `AGENTS.md`: mọi tác vụ Unity Editor, UI, Physics, URP, Web/Mobile Build ưu tiên gọi `using-unity` có sẵn ở cấp Global).*
3. **Templates & Git:**
   - Copy `<VAULT>/templates/docs/GDD_TEMPLATE.md` → `<PROJECT_DIR>/docs/GDD.md`
   - Copy `<VAULT>/templates/specs/FEATURE_SPEC_TEMPLATE.md` → `<PROJECT_DIR>/specs/_TEMPLATE.md`
   - Copy `<VAULT>/templates/agents/CURRENT_TASK.md` → `<PROJECT_DIR>/.agents/CURRENT_TASK.md`
   - Copy `<VAULT>/templates/release/RELEASE_CHECKLIST.md` và `ASSET_CREDITS.md` → `<PROJECT_DIR>/docs/`
   - Copy `<VAULT>/templates/release/STEAM_CHECKLIST.md`, `MOBILE_CHECKLIST.md`, `POST_LAUNCH.md` → `<PROJECT_DIR>/docs/release/`
   - Copy `<VAULT>/templates/docs/CHANGELOG_TEMPLATE.md` → `<PROJECT_DIR>/docs/CHANGELOG.md`
   - Copy `<VAULT>/templates/docs/ROADMAP.md`, `BACKLOG.md`, `ARCHITECTURE.md` → `<PROJECT_DIR>/docs/`
   - Copy `<VAULT>/templates/qa/*` → `<PROJECT_DIR>/docs/qa/`
   - Copy `<VAULT>/templates/marketing/*` → `<PROJECT_DIR>/docs/marketing/`
   - Copy `<VAULT>/templates/legal/*` → `<PROJECT_DIR>/docs/legal/`
   - Copy `<VAULT>/templates/analytics/ANALYTICS_PLAN.md` → `<PROJECT_DIR>/docs/analytics/`
   - Copy `<VAULT>/templates/gitignore/unity6.gitignore` → `<PROJECT_DIR>/.gitignore`
   - Copy `<VAULT>/templates/gitattributes/unity6.gitattributes` → `<PROJECT_DIR>/.gitattributes`
   - Nếu làm 3D, copy `<VAULT>/blender-scripts/*.py` → `<PROJECT_DIR>/tools/blender/`
4. **Cầu nối MCP cho Unity (để AI tự làm thay người dùng):**
   - Trong `using-unity` có sẵn `unity-cli` và `unity-pipeline` (`com.unity.pipeline`). Nếu muốn điều khiển Unity Editor sâu hơn qua MCP chuẩn cộng đồng, hướng dẫn cài thêm package UPM `CoplayDev/unity-mcp` hoặc `com.ivanmurzak.unity.mcp` (`IvanMurzak/Unity-MCP`).

---

## 3. Lưu ý chi phí & giới hạn Unity 6
* Bản **Unity 6 Personal** miễn phí hoàn toàn (và **được phép tắt màn hình Splash "Made with Unity"**) chừng nào doanh thu gộp / vốn gọi trong 12 tháng gần nhất **dưới \$200,000**.
* Để export Console (PlayStation, Xbox, Nintendo Switch) sau này sẽ cần nâng lên gói trả phí Unity Pro.
