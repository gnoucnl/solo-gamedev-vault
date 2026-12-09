# Prompt 07: Bàn Giao Phiên (Chống Mất Ngữ Cảnh Khi Mở Chat Mới / Đổi AI Free)

Dùng khi cuộc trò chuyện đã dài (hoặc sắp chạm giới hạn quota) trước khi chuyển sang phiên mới / VS Code Cline + Gemini Flash Free:

```text
Hãy tóm tắt ngắn gọn (<300 từ) vào file `.agents/HANDOFF.md` để phiên AI tiếp theo làm tiếp ngay:
1. Các tính năng đã xong và đã qua test.
2. Tính năng đang làm dở (chỉ rõ tên file & đường dẫn spec trong `specs/`).
3. Các lỗi tồn đọng hoặc việc cần làm ngay ở lượt sau.
4. Xác nhận trạng thái `git status` hiện tại đã commit sạch chưa.
```
