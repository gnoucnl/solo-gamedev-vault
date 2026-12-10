---
name: fix-discipline
description: >
  Quy trình sửa bug/lỗi một lần cho đúng: đo lỗi trước khi sửa, một giả thuyết một fix,
  dừng sau hai lần thất bại, không "fix chồng fix". Dùng khi sửa bug, lỗi console,
  regression, hoặc khi thấy mình/chương trình đang sửa đi sửa lại cùng một lỗi.
---

# Fix Discipline (Sửa một lần cho đúng — không fix chồng fix)

> Nguồn gốc: bài đăng r/ClaudeAI (2026-11) về workflow solo game dev + tổng hợp r/ClaudeWorkflows.
> Vault đã có vòng kiểm chứng trong `visual-qa-playtest`; skill này bổ sung **kỷ luật sửa**, thứ hay gây tốn token nhất khi lỗi không biến mất.

## 1. Đo trước, sửa sau

Trước khi chạm vào code, ghi lại chính xác:

- **Triệu chứng:** thông báo lỗi đầy đủ, hoặc hành vi quan sát được (kèm ảnh/log).
- **Tái hiện:** thao tác/seed/lệnh chạy lại được lỗi 100% (hoặc xác định tỷ lệ tái hiện).
- **Phạm vi:** file/scene/hệ thống nào chắc chắn liên quan; điều gì **không** được đổi.

Không có bước tái hiện → dừng lại hỏi người dùng thêm thông tin, đừng đoán.

## 2. Một giả thuyết, một fix, một lần kiểm chứng

1. Phát biểu giả thuyết ngắn: "Lỗi vì X, sửa bằng Y".
2. Chỉ sửa đúng phần liên quan giả thuyết (tối thiểu thay đổi — theo `AGENTS.md` dự án).
3. Chạy lại đúng phép tái hiện ở mục 1. Kết quả chỉ có 2 loại: hết lỗi, hoặc không.
4. Hết lỗi → commit checkpoint ngay (`git commit -m "fix: ..."`) rồi mới làm việc khác.

## 3. Luật dừng sau 2 lần thất bại

- Fix lần 1 hỏng → quay lại mục 1, đổi giả thuyết (không vá thêm lên fix cũ).
- Fix lần 2 hỏng → **DỪNG**. Không sửa tiếp. Báo cáo người dùng:
  - Những gì đã thử và loại trừ.
  - Giả thuyết còn khả dĩ nhất + lý do.
  - Đề xuất hướng khác: revert commit gần nhất, cô lập bug bằng test tối thiểu, hoặc chuyển người thật/MCP trace.
- Lý do: lỗi sửa đi sửa lại 3+ lần là dấu hiệu hiểu sai hệ thống, tiếp tục chỉ đốt token và sinh regression mới.

## 4. Cấm "fix chồng fix"

- Không thêm `if` đặc cách, không vô hiệu hóa test, không đổi giá trị bừa để "hết báo lỗi" khi chưa hiểu nguyên nhân.
- Nếu buộc phải workaround tạm để đi tiếp: ghi rõ vào `.agents/CURRENT_TASK.md` (mục Lỗi/blocker) + comment `TODO(fix):` tại chỗ đó, và nói với người dùng trước.

## 5. Bug fix phải có bằng chứng

- Với bug logic: viết test chạy **thất bại trên code cũ** và **pass trên code mới** (hoặc lệnh tái hiện rõ ràng trước/sau).
- Với bug hiển thị/UI: chụp ảnh trước và sau cùng trạng thái, nộp cho người dùng.
- Ghi 2–3 dòng vào `LESSONS_LEARNED.md` nếu nguyên nhân là bẫy lặp lại (vấn đề → nguyên nhân → quy tắc tránh).

## 6. sau 2 lần dừng — checklist báo cáo

```text
Đã loại trừ: <giả thuyết 1, giả thuyết 2>
Bằng chứng: <log/test/ảnh>
Giả thuyết còn lại: <...>
Đề xuất: <revert | cô lập | cần người quyết>
```