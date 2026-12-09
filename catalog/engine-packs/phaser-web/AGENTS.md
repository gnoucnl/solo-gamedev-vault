# PROJECT RULES — PHASER (2D WEB GAME VIBE CODING)

## 1. Vai trò & Quy trình Agent-First
- Toàn bộ code viết bằng **TypeScript + Vite + Phaser**. AI chịu trách nhiệm viết code, chạy dev server (`npm run dev`), tự mở trình duyệt kiểm tra qua `browser` subagent / `chrome-devtools` (console error, layout, input, screenshot) trước khi gửi người dùng duyệt.
- Dùng **Context7** tra API Phaser (đặc biệt phiên bản Phaser 3 vs Phaser 4) trước khi dùng tính năng mới.

## 2. Kiến trúc Code sạch
- Tách rõ `src/scenes/` (Boot, Preload, Menu, Game, HUD), `src/entities/`, `src/systems/`, `src/config/` (data JSON/TS).
- Không nhồi toàn bộ game vào 1 file `GameScene.ts` (>300 dòng phải tách class/system).
- Hỗ trợ sẵn Mobile Web: dùng `Phaser.Scale.FIT` + `autoCenter: Phaser.Scale.CENTER_BOTH`, xử lý cả bàn phím lẫn `pointer` / touch controls.

## 3. Quy trình kiểm chứng
- Chạy `npm run build` (check TypeScript strict không lỗi) → mở game qua `browser` kiểm tra console sạch + ảnh chụp → `git commit` sau mỗi tính năng ổn định.
