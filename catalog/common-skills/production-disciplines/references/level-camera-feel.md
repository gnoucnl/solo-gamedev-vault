# Level Design, Camera & Game Feel

## 1. Level layout

- Dạy cơ chế bằng **level**, không bằng popup: giới thiệu an toàn → thử thách → kết hợp.
- Một màn hình/màn chơi có một ý tưởng chính; đừng nhồi 5 cơ chế mới.
- Dùng landmark/ánh sáng/màu để dẫn đường; tránh đường cụt không dấu hiệu.
- Gating rõ: khóa cửa phải có tín hiệu (màu, âm thanh, UI).
- Tránh soft-lock: luôn có đường quay lại hoặc reset checkpoint.
- Test đường đi của người mới: không cần hướng dẫn miệng vẫn qua được màn đầu.

## 2. Checkpoint & respawn

- Checkpoint trước đoạn khó, không bắt chơi lại quá 30–60s.
- Respawn nhanh (< 2s), giữ trạng thái item đã nhặt nếu hợp lý.
- Death phải rõ nguyên nhân (va chạm gì, đòn gì).

## 3. Camera

- Follow có smoothing, không rung giật theo frame.
- Deadzone nhỏ để nhân vật không dính tâm màn hình.
- Look-ahead theo hướng di chuyển (0.2–0.5s).
- Giới hạn camera trong biên level; tránh lộ vùng trống.
- Screen shake: biên độ nhỏ, giảm dần, có toggle tắt.
- Zoom theo tình huống (boss/khám phá) nhưng không gây mất kiểm soát.
- 3D: collision camera, tránh xuyên tường.

## 4. Game feel / juice

- **Input buffer** (0.1–0.15s) + **coyote time** (0.1s) cho platformer.
- **Hit-stop** 0.03–0.08s khi đánh trúng.
- **Squash & stretch**, flash trắng, particle, SFX đồng bộ.
- **Easing**: không dùng tuyến tính cho UI/camera; dùng ease-out/ease-in-out.
- Phản hồi trong ≤ 100ms cho hành động quan trọng.
- Không lạm dụng: hiệu ứng phải giúp đọc trạng thái, không che gameplay.

## 5. Đọc trạng thái (readability)

- Màu/viền/silhouette phân biệt enemy, platform, hazard.
- Telegraph đòn đánh trước khi xảy ra.
- UI/HUD không che vùng quan trọng.
- Test ảnh chụp màn hình nhỏ: vẫn nhận ra vật thể chính.

## 6. Checklist

- [ ] Người mới chơi hiểu mục tiêu trong 30s đầu.
- [ ] Không có soft-lock ở màn đã test.
- [ ] Camera không rung/giật, có deadzone.
- [ ] Có thể tắt screen shake/flash.
- [ ] Mỗi cơ chế mới được dạy bằng level.
- [ ] Respawn nhanh, checkpoint hợp lý.
