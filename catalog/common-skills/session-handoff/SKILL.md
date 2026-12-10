---
name: session-handoff
description: >
  Bàn giao phiên làm việc sạch: guard ngữ cảnh dài, ghi nhớ quyết định đã bị từ chối,
  và handoff sang phiên mới hoặc agent/model khác không mất trí. Dùng khi session kéo
  dài, khi bắt đầu phiên mới, khi chuyển model/agent, hoặc trước khi nghỉ.
---

# Session Handoff (Phiên mới không mất trí, không đề xuất lại điều đã bị từ chối)

> Nguồn gốc: r/ClaudeAI (2026-11) + `tariqrahiman/godot-agent-studio` (PROGRESS/DECISIONS/LESSONS/IDEAS) + "Your Game Is A Harness" (kylekukshtel.com).
> Vault đã có `.agents/CURRENT_TASK.md` và `LESSONS_LEARNED.md`; skill này chuẩn hóa **khi nào và ghi vào đâu**.

## 1. Guard ngữ cảnh dài

Dấu hiệu phiên đã "bẩn" — chủ động đề nghị mở phiên mới:

- Đã sửa-sai-sửa cùng một vùng code 3+ vòng.
- Context chứa nhiều lệnh thử nghiệm đã loại bỏ, lỗi cũ đã hết hiệu lực.
- Agent bắt đầu "tự improvement" những không được hỏi (dấu hiệu ô nhiễm ngữ cảnh).

Xử lý: hoàn tất việc đang dở → cập nhật handoff (mục 2) → mở phiên mới sạch, chỉ nạp lại đúng 4 file.

## 2. Files bộ nhớ của dự án (`.agents/`)

| File | Ghi gì | Khi nào |
| :--- | :--- | :--- |
| `CURRENT_TASK.md` | Việc đang làm, blocker, commit sạch/chưa, ghi chú phiên sau | Cuối mỗi phiên, trước khi nghỉ |
| `DECISIONS.md` | Quyết định **đã chốt** + quyết định **đã bị từ chối** (kèm lý do) | Ngay khi người dùng từ chối/duyệt một phương án |
| `LESSONS` (dùng `LESSONS_LEARNED.md` của vault) | Bẫy kỹ thuật đã trả giá | Sau bug/lỗi xương máu |
| `IDEAS.md` | Ý tưởng agent đưa ra nhưng **chưa làm** (parking lot) | Khi bị từ chối vì ngoài phạm vi, không phải vì sai |

Quy tắc DECISIONS: mục "BỊ TỪ CHỐI" là danh sách cấm đề xuất lại trừ khi người dùng đổi ý. Mỗi dòng: ngày — quyết định — lý do — ai quyết.

## 3. Handoff sang phiên/agent khác

Khi kết thúc phiên, ghi vào `CURRENT_TASK.md` theo mẫu:

```text
## Đang làm
- Tính năng: <tên> | Spec: <đường dẫn> | File chính: <liệt kê> | Trạng thái: <xong/chưa>
## Việc tiếp theo
1. <bước cụ thể, có thể test được>
## Lỗi / blocker
- <mô tả + những gì đã thử theo fix-discipline>
## Đã chốt / đã từ chối (con trỏ DECISIONS.md)
- <2-3 dòng quan trọng nhất>
## Git
- Nhánh: <...> | Commit gần nhất: <hash + mô tả> | Sạch: [ ]
```

## 4. Nạp lại phiên mới (thứ tự đọc)

1. `.agents/CURRENT_TASK.md` (đang làm gì, blocker).
2. `AGENTS.md` của dự án (luật).
3. `docs/GDD.md` + spec được nêu trong CURRENT_TASK.
4. `.agents/DECISIONS.md` (tránh đề xuất lại điều đã bị từ chối) + `.agents/IDEAS.md` (ý tưởng chờ).

Không quét repo. Không đọc `upstream/`. Chỉ mở đúng file trên.

## 5. Khi chuyển model/agent giữa chừng

- Chạy `/compact` hoặc tự tạo bản tóm tắt trạng thái vào `CURRENT_TASK.md` trước khi đổi.
- Nhớ rằng model mới không có "trí nhớ" hội thoại cũ — mọi thứ cần biết phải nằm trong file.
- Kiểm tra version pin trong `.agents/vault-manifest.json` nếu đổi từ vault provisioning.