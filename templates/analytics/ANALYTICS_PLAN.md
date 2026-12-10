# Analytics Plan — [Tên game]

> Chỉ thu thập khi cần. Luôn có privacy policy và opt-out.

## 1. Câu hỏi cần trả lời

- Người chơi có hiểu mục tiêu không?
- Họ bỏ ở đâu?
- Tính năng nào được dùng?
- Phiên chơi dài bao lâu?

## 2. Sự kiện tối thiểu

| Sự kiện | Thuộc tính | Mục đích |
| :--- | :--- | :--- |
| `game_start` | version, platform | đo mở game |
| `level_start` | level_id | funnel |
| `level_complete` | level_id, time | tỉ lệ xong |
| `level_fail` | level_id, cause | điểm khó |
| `settings_changed` | key | mức dùng |
| `quit` | scene, time | điểm thoát |

## 3. Không thu thập

- Tên/email/IP đầy đủ (nếu không cần).
- Nội dung chat/voice.
- Dữ liệu nhạy cảm.

## 4. Công cụ

- [ ] Offline log + opt-in upload.
- [ ] GameAnalytics/Unity Analytics/Godot custom.
- [ ] Crash: Sentry/Backtrace hoặc log thủ công.

## 5. Opt-out

- Vị trí trong settings:
- Mặc định: [on/off]
- Mô tả cho người chơi:

## 6. Đọc số liệu

- Tỉ lệ xong màn 1 (mục tiêu > 60–70% nếu casual).
- Điểm fail nhiều nhất → xem lại level.
- Thời gian phiên trung bình.
- So sánh trước/sau patch.

## 7. Tuân thủ

- [ ] Privacy policy cập nhật.
- [ ] Consent trước khi gửi dữ liệu (nếu cần).
- [ ] Có cách xóa dữ liệu theo yêu cầu.
