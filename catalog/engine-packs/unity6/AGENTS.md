# PROJECT RULES — UNITY 6 (AGENT-FIRST VIBE CODING)

## 1. Tận dụng Plugin Global `using-unity`
- Bạn đã có sẵn plugin chính chủ Unity (`using-unity`, 33 skill). **Luôn kiểm tra và đọc skill tương ứng trong `using-unity` trước khi làm task Unity** (UI, Physics, URP, Input, Web/Mobile Optimize, `unity-cli`, `unity-pipeline`).

## 2. Nguyên tắc Agent-First & Tiết kiệm Quota
- AI tự viết script C#, tạo editor script tự động hóa setup scene/prefab, chạy `unity-cli` / `unity-pipeline` (compile, PlayMode test, chụp screenshot) trước khi trình người dùng duyệt.
- Không sửa file `.unity` hay `.prefab` bằng tay dạng raw text đoán mò; hãy dùng Unity Editor script (`[MenuItem]` / batchmode) hoặc MCP (`unity-mcp`) để dựng đối tượng sạch sẽ.

## 3. Kiến trúc C# chống Spaghetti Code
- **Tách Logic khỏi MonoBehaviour:** Logic game thuần (tính toán, state, inventory) viết bằng Plain C# Class (POCO) dễ unit test.
- **ScriptableObject Architecture (SOAP):** Dùng `ScriptableObject` cho biến dùng chung, cấu hình chỉ số và Game Event (`GameEventSO`) thay cho Singleton tràn lan hoặc `FindObjectOfType` trong `Update()`.
- **Cache Component:** Mọi `GetComponent` đặt trong `Awake()`, không gọi trong `Update()`.
- **Sẵn sàng Web & Mobile:** Dùng New Input System (`InputAction`), Canvas Scaler (`Scale With Screen Size`), tách logic tải asset nhẹ.

## 4. Quy trình & Git Checkpoint
- Viết `specs/<tinh-nang>.md` trước khi code → Code gọn từng bước → Compile + Test không lỗi → Trình ảnh/kết quả cho người dùng duyệt → `git commit`.
