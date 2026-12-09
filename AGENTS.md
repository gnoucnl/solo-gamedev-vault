# AGENTS.md — Solo Game Dev Vault

> File này dành cho AI agent khi mở **chính vault** này. Nếu bạn đang mở một project game được provision từ vault, hãy đọc `AGENTS.md` của project đó thay vì file này.

## 1. Đây là gì?

Đây là **kho quy trình + skill + template**, không phải project game. Không có code gameplay để sửa ở đây.

## 2. Quy tắc bắt buộc

1. **Đọc `MASTER_ROUTER.md` trước** khi làm bất cứ việc gì.
2. **Tuyệt đối không quét hoặc đọc toàn bộ `upstream/`** — 2.329 file, ~49 MB, dễ tràn context. Chỉ đọc đúng file được playbook chỉ định.
3. **Không sửa `upstream/`**. Đó là repo nguồn mở, được cập nhật bằng `scripts/03-update-vault.ps1`.
4. **Không tạo code game trong vault.** Muốn làm game, provision một project mới bằng `scripts/02-provision-project.ps1`, rồi mở thư mục đó làm workspace.
5. **Không sửa `README.md`, `AGENTS.md`, `LICENSE`** trừ khi người dùng yêu cầu rõ ràng.
6. **Tiết kiệm token:** trả lời ngắn, chỉ đọc file liên quan, không tóm tắt lại toàn bộ tài liệu.
7. **Tôn trọng file của người dùng:** trước khi xóa/ghi đè, kiểm tra xem đó có phải thay đổi đang làm dở không.

## 3. Khi người dùng muốn làm game

1. Hỏi hoặc xác định: engine, 2D/3D, thể loại, nền tảng.
2. Mở đúng **1 playbook** trong `playbooks/`.
3. Chạy `scripts/02-provision-project.ps1` nếu chưa có project.
4. Chuyển sang workspace của project game mới và làm theo `AGENTS.md` ở đó.
5. Không viết code gameplay trước khi có `docs/GDD.md` và spec đầu tiên.

## 4. Khi người dùng muốn bảo trì vault

- Cập nhật upstream: `scripts/03-update-vault.ps1`.
- Commit/backup: `scripts/04-commit-vault.ps1`.
- Ghi bài học mới vào `LESSONS_LEARNED.md` (2–5 dòng, đúng mục).
- Nếu sửa template/script, cập nhật `CHANGELOG.md` và tăng `vaultVersion` trong `scripts/02-provision-project.ps1`.

## 5. Ngân sách context gợi ý

- Đọc tối đa: `AGENTS.md` + `MASTER_ROUTER.md` + 1 playbook + 1–2 file trong `references/`.
- Không đọc quá 5 file liên tiếp nếu không cần.
- Với task lớn, dùng subagent `explore` để tìm file thay vì đọc cả cây thư mục.
