# AI AGENT BOOTSTRAP (Dùng để giao việc cho AI cài đặt bộ Skill vào bất kỳ dự án nào)

Nếu bạn đã copy thư mục Kho Tổng (hoặc mở dự án mới và muốn AI tự lấy bộ skill từ Kho Tổng ở `C:\Users\GnouC\.gemini\antigravity\scratch\solo-gamedev-vault`), hãy gửi cho AI đúng 1 câu sau (thay phần `[...]` theo game của bạn):

```text
Hãy đọc C:\Users\GnouC\.gemini\antigravity\scratch\solo-gamedev-vault\MASTER_ROUTER.md.
Tôi muốn thiết lập dự án hiện tại để làm game [2D / 3D], thể loại [ví dụ: Platformer / Top-down / Roguelike], bằng engine [Godot 4 / Unity 6 / Phaser], mục tiêu [PC + Web / Mobile].
Hãy làm theo đúng Playbook tương ứng để cài đặt AGENTS.md, .agents/skills/, .gitignore, templates GDD/specs và CI/CD vào dự án này, sau đó tóm tắt ngắn gọn những gì đã cài và hỏi tôi về ý tưởng game (GDD).
```

---

## Quy trình tự động dành cho AI Agent khi nhận lệnh trên

1. Đọc `AGENTS.md` của vault, sau đó đọc `MASTER_ROUTER.md` tại đường dẫn Kho Tổng (tuyệt đối không đọc toàn bộ `upstream/`).
2. Xác định đúng 1 Playbook trong `playbooks/`.
3. Nếu dự án chưa có `AGENTS.md` hoặc `.agents/skills/`, thực hiện copy/tổng hợp đúng các file mà Playbook yêu cầu vào thư mục gốc của dự án đích.
4. Ghi lại file `.agents/vault-manifest.json` với `vaultVersion` (`1.4.1`), `engine`, `provisionedAt` để tránh lệch phiên bản về sau.
5. Kiểm tra skeleton đã đủ: `project.godot`, `scenes/main.tscn`, `tests/test_runner.gd`, `export_presets.cfg`, `.agents/CURRENT_TASK.md`. Nếu thiếu, copy từ `templates/` tương ứng.
6. Kiểm tra docs production: `docs/qa/`, `docs/marketing/`, `docs/legal/`, `docs/release/`, `docs/analytics/`. Nếu thiếu, copy từ `templates/` tương ứng (không ghi đè file đã có).
7. Không tạo sẵn code gameplay khi chưa có `docs/GDD.md` (1 trang) và `specs/` cho tính năng đầu tiên. Hãy hỏi người dùng về ý tưởng Core Loop 30 giây để bắt đầu viết `docs/GDD.md`.
8. Kết thúc mỗi phiên: cập nhật `.agents/CURRENT_TASK.md` và nhắc người dùng `git commit`.
