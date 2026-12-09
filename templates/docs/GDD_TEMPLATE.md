# Game Design Document (GDD 1 Trang — Living Document)

> **Nguyên tắc Solo Dev:** Giữ tài liệu này gọn trong 1 trang. Đừng viết tiểu thuyết trước khi có bản chơi thử! Mục tiêu đầu tiên là **Vertical Slice** (1 màn hoàn chỉnh từ Menu → Chơi → Thắng/Thua → Chơi lại).

## 1. Thông tin cơ bản
- **Tên dự án:** [Tên game]
- **Engine & Ngôn ngữ:** Godot 4.x (GDScript) / Unity 6 / Phaser
- **Góc nhìn & Art Style:** [2D Top-down Pixel / 2D Side-scroller / 3D Low-poly Toon / ...]
- **Nền tảng mục tiêu:** Giai đoạn 1: PC + Web (itch.io) | Giai đoạn 2: Android + iOS
- **Câu tóm tắt (1 câu bán hàng):** *[Thể loại] kết hợp [cơ chế độc đáo], nơi người chơi [mục tiêu chính].*

## 2. Core Loop (Vòng lặp 30 giây)
1. **Hành động:** Người chơi làm gì liên tục? (VD: né đòn, thu thập, ghép thẻ...)
2. **Thử thách / Phản hồi:** Game phản ứng ra sao? (VD: kẻ địch tấn công, combo tăng tốc, camera rung...)
3. **Phần thưởng / Tiến triển:** Thắng/thua dẫn tới nâng cấp hoặc vòng tiếp theo gì?

## 3. USP — Điểm khác biệt duy nhất
- Chỉ chọn **1–2 điểm** khiến game này đáng chơi hơn game cùng thể loại:
  1. ...
  2. ...

## 4. Non-Goals (NHỮNG THỨ TUYỆT ĐỐI CHƯA LÀM ở Vertical Slice)
- [ ] Không multiplayer online (trừ khi là game online thuần)
- [ ] Không 50 màn chơi / 100 loại vũ khí — chỉ làm **1 màn mẫu, 1–2 kẻ địch, 1 boss/mục tiêu**
- [ ] Không cốt truyện dài dòng / hệ thống skill tree phức tạp ở giai đoạn 1

## 5. Khung Kỹ Thuật & Tỉ Lệ Màn Hình (Chuẩn bị sẵn cho Web + Mobile)
- **Độ phân giải gốc (Base Viewport):** `1280x720` (Ngang) hoặc `720x1280` (Dọc) — Stretch `canvas_items` / `expand`
- **Điều khiển:** Chuột/Phím (PC/Web) + Touch/Virtual Joystick dự phòng (Mobile)
- **Nguồn Art & Audio 0đ:** Greybox trước → Kenney / Poly Pizza / Poly Haven / Bfxr / BeepBox → Blender/Pixelorama

## 6. Lộ trình Vertical Slice (Checklist cột mốc)
- [ ] **Mốc 1 (Greybox):** Nhân vật di chuyển/hành động cơ bản trên khối hộp, chưa cần art đẹp
- [ ] **Mốc 2 (Core Loop):** Có kẻ địch/chướng ngại, điều kiện thắng & thua, chơi lại được
- [ ] **Mốc 3 (Art + Shader + Audio):** Thay asset thật (2D/3D), thêm âm thanh SFX + nhạc nền + juice
- [ ] **Mốc 4 (Playtest & Ship Web):** AI chạy test tự động + test trên itch.io HTML5 lấy phản hồi
