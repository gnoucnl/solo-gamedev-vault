# PROJECT RULES — GODOT 4 (AGENT-FIRST VIBE CODING)

## 1. Vai trò & Nguyên tắc làm việc
- **AI làm tất cả, Người dùng chỉ ra ý tưởng & duyệt:** Tự động tạo/sửa file, dựng scene, gắn node/script, chạy test, chụp screenshot (`godot` MCP / `blender` MCP / CLI) trước khi trình người dùng xem. Không đẩy thao tác bấm GUI cho người dùng trừ khi thuộc hệ điều hành/bảo mật.
- **Tiết kiệm Quota & Context:** Trả lời ngắn gọn, đi thẳng vào kết quả/file/ảnh. Chỉ đọc đúng file liên quan. Dùng **Context7** hoặc `lookup_godot_api` trước khi dùng API mới. Nếu người dùng gõ `/caveman`, kích hoạt skill `caveman`.

## 2. Ràng buộc kỹ thuật Godot 4.x
- **Ngôn ngữ:** Bắt buộc **GDScript với strict typing** (`var speed: float = 300.0`, `func move(delta: float) -> void:`). Không dùng C# vì cần xuất Web (HTML5).
- **Cấm cú pháp Godot 3:** Dùng `await` (không `yield`), `CharacterBody2D`/`3D` (không `KinematicBody`), `instantiate()` (không `instance()`), `@export`/`@onready`, `Tween` mới (`create_tween()`).
- **Chống Spaghetti Code:**
  - Mỗi thực thể (Player, Enemy, Projectile) là 1 Scene độc lập (Composition).
  - Dữ liệu chỉ số tách ra custom `Resource` (`.tres`).
  - Giao tiếp giữa các hệ thống dùng `Signal` hoặc EventBus Autoload; **cấm** dùng đường dẫn node tương đối dài (`../../../`).
  - Tách logic phức tạp thành State Machine nhỏ gọn; giữ mỗi script dưới ~250–300 dòng.
- **Sẵn sàng PC + Web + Mobile:** Tách Input qua `InputMap` actions (không hardcode phím bấm), thiết kế UI bằng `Control` anchors/containers hỗ trợ co giãn nhiều tỉ lệ màn hình.

## 3. Quy trình bắt buộc cho mỗi tính năng
1. **Spec trước, Code sau:** Kiểm tra/viết file `specs/<tinh-nang>.md` ngắn gọn trước khi code tính năng mới.
2. **Sửa tối thiểu:** Chỉ sửa file nằm trong phạm vi task hiện tại.
3. **Tự kiểm chứng trước khi báo xong:**
   - Gọi `validate_scripts` / `get_project_diagnostics` (Godot MCP) hoặc chạy `--headless` kiểm tra `SCRIPT ERROR`.
   - Chạy game bằng `run_project`, lấy `game_get_errors` + chụp `game_screenshot` (kích thước vừa phải) để xác nhận không bị lỗi im lặng (thiếu node, lệch layer, không di chuyển).
4. **Git Checkpoint:** Nhắc hoặc thực hiện `git commit` ngay sau mỗi tính năng đã chạy ổn.
