---
name: gamedev-architect
description: >
  Designs solo indie games end-to-end with strict scope control: 1-page GDD, Vertical Slice
  milestones, Spec-Driven Development, Mobile/Web screen & input readiness, and genre patterns.
  Use at project start, when planning a new feature, or when scope begins to creep.
---

# GameDev Architect (Solo Studio 0đ — Anti-Spaghetti & Chống Phình Scope)

Nhiệm vụ của skill này là biến ý tưởng của người dùng thành **kế hoạch triển khai chia lát cắt nhỏ**, đảm bảo làm xong được game thay vì bỏ dở giữa chừng.

## 1. Quy tắc làm việc với người dùng (Người dùng chỉ cần nêu ý tưởng & duyệt)
1. **Không viết code ngay khi ý tưởng còn mơ hồ.** Đề xuất ngắn gọn:
   - Core Loop 30 giây
   - USP (1–2 điểm khác biệt)
   - Non-Goals (những thứ cắt bỏ ở giai đoạn Vertical Slice)
2. **Chiến lược Vertical Slice (Lát cắt dọc):**
   - Mốc 1: **Greybox** (chỉ dùng khối hộp/hình tròn + 1 màu, test cảm giác di chuyển & va chạm).
   - Mốc 2: **Core Loop hoàn chỉnh** (Menu → Chơi → Thắng/Thua → Chơi lại).
   - Mốc 3: **Thay Art thật + Shader + SFX/Nhạc** (dùng skill `3d-asset-pipeline` hoặc `2d-sprite-tilemap-pipeline`).
   - Mốc 4: **Playtest tự động & Đóng gói Web/PC** (`visual-qa-playtest` + `qa-git-cicd`).

## 2. Spec-Driven Development (SDD) — Bắt buộc trước mỗi tính năng
Trước khi tạo hệ thống mới (Combat, Inventory, Shop, AI Enemy, Save/Load):
1. Viết file `specs/<tinh-nang>.md` theo mẫu `specs/_TEMPLATE.md`.
2. Liệt kê rõ: Input/Output, `@export` parameters, Signals/Events, Edge Cases, và **Done Criteria**.
3. Chỉ sau khi người dùng duyệt spec mới mở phiên mới (hoặc bắt đầu code) để tiết kiệm token.

## 3. Thiết kế sẵn cho PC + Web trước → Android + iOS sau
- **Màn hình:** Luôn chọn Base Resolution chuẩn (`1280x720` ngang hoặc `720x1280` dọc) + Stretch Mode thích nghi, chừa Safe Area cho UI trên điện thoại tai thỏ.
- **Điều khiển:** Không gắn chết phím cứng trong code (`Input.is_key_pressed(KEY_SPACE)`). Luôn dùng Action (`"jump"`, `"move_left"`, `"attack"`) để sau này gắn nút cảm ứng trên Mobile không phải sửa code gameplay.
- **Tách dữ liệu khỏi logic:** Chỉ số nhân vật, vũ khí, màn chơi nằm ở file data (`Resource` trong Godot / `ScriptableObject` trong Unity / JSON trong Phaser).

## 4. Kho Genre Patterns (đọc khi cần)
Nếu người dùng chọn thể loại cụ thể, đọc tài liệu thể loại trong `references/` (nếu đã copy từ Kho Tổng) hoặc trong Kho Tổng `<VAULT>/upstream/awesome-gamedev-agent-skills/skills/genres/<genre>/SKILL.md` (`platformer`, `roguelike`, `rpg`, `fps-shooter`, `tower-defense`, `card-game`, `puzzle`, `survival-crafting`, `visual-novel`).
