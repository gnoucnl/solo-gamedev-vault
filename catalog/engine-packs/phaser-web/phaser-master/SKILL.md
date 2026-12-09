---
name: phaser-master
description: >
  Master index for Phaser 2D browser game development (TypeScript, Scenes, Arcade Physics,
  Scale Manager, Web & Mobile touch). Read subfiles in references/ on demand.
---

# Phaser Master Skill

Đọc tệp tương ứng trong `references/` khi làm việc với Phaser:
- **Core, Scenes, Lifecycle, Assets & Scale Manager:** `references/phaser-core.md`
- **Arcade Physics, Colliders, Overlaps & Bodies:** `references/phaser-arcade-physics.md`

## Vòng lặp tự kiểm tra Web
1. Chạy `npx tsc --noEmit` hoặc `npm run build` để đảm bảo không lỗi type.
2. Khởi chạy server dev ở chế độ nền (daemon), dùng `browser` subagent hoặc `chrome-devtools` mở `http://localhost:<port>`, kiểm tra không có console error, thử thao tác phím/chuột, chụp screenshot trình người dùng duyệt.
