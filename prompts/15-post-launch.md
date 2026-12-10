# Prompt 15: Sau Phát Hành & Hotfix

Dùng trong 72h đầu sau launch hoặc khi nhận bug nghiêm trọng:

```text
Đọc `production-disciplines/references/release-ops.md` và `docs/release/POST_LAUNCH.md`.
Tình hình: [đã launch trên kênh nào, phản hồi/crash hiện tại].

Hãy:
1. Phân loại phản hồi/bug theo S1–S4; tách "phải sửa ngay" và "để bản sau".
2. Đề xuất hotfix tối thiểu cho S1/S2; không đổi save schema nếu không có migration.
3. Viết changelog hotfix và quy trình test lại smoke + save cũ.
4. Soạn phản hồi công khai ngắn, trung thực, có mốc thời gian.
5. Đề xuất 3 việc cải thiện cho bản tiếp theo dựa trên dữ liệu.
6. Ghi bài học vào `LESSONS_LEARNED.md`.
7. Nhắc tôi backup build và tag bản hotfix.
```
