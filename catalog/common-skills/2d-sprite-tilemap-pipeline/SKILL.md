---
name: 2d-sprite-tilemap-pipeline
description: >
  2D art, pixel art, sprite sheet, UI icon, and LDtk/Tiled tilemap pipeline using 100% free
  tools (Kenney CC0, Pixelorama, LibreSprite, Krita, Inkscape, LDtk, Tiled). Covers pixel-perfect
  import settings, alpha validation, and coherent art direction. Use for 2D visual assets and maps.
---

# 2D Sprite & Tilemap Pipeline Skill (0đ — Chuẩn Pixel & Vector)

## 1. Chọn công cụ miễn phí theo phong cách
- **Lấy asset có sẵn nhanh (CC0):** **Kenney.nl** (sprites, UI, tilesets đồng bộ) hoặc **Itch.io Free Assets** (lọc kỹ license).
- **Pixel Art & Sprite Animation:** **Pixelorama** (MIT, xuất PNG/Sprite Sheet mượt cho Godot) hoặc **LibreSprite**.
- **Hand-drawn / Painted 2D:** **Krita** (vẽ nhân vật/nền) + **Inkscape** (UI vector sắc nét mọi độ phân giải).
- **Thiết kế màn chơi 2D nhanh:** **LDtk** (auto-tile thông minh, xuất JSON/Godot plugin) hoặc **Tiled**.
- **Âm thanh 2D / Retro kèm theo:** **Bfxr** / **ChipTone** (SFX) + **BeepBox** / **Bosca Ceoil** (Nhạc nền).

## 2. Quy tắc kỹ thuật bắt buộc (tránh mờ & sai va chạm)
1. **Pixel Art không bị nhòe (Blurry Fix):**
   - Trong Godot 4: đặt Default Texture Filter thành **`Nearest`** (hoặc chỉnh per-node `TextureFilter = Nearest`), tắt mipmaps cho 2D pixel.
   - Camera / Viewport: dùng Stretch Mode `viewport` (hoặc `canvas_items` với pixel snap) và kích thước gốc chia chẵn (vd: `320x180`, `480x270`, `640x360`).
2. **Sprite Sheet & Pivot:**
   - Mọi frame trong cùng 1 animation phải cùng kích thước ô (vd: `32x32`, `64x64`), chân nhân vật chạm cùng 1 đường đáy hoặc tâm pivot cố định để không bị giật khung hình khi chạy animation.
3. **Kiểm tra nền trong suốt (Fake Checkerboard / Alpha):**
   - Nếu sinh/tải ảnh từ AI hoặc web, luôn kiểm tra kênh Alpha thật bằng script `asset_report.py` và ghép contact sheet bằng `build_preview_sheet.py` (có sẵn trong `<VAULT>/upstream/awesome-gamedev-agent-skills/skills/disciplines/create-game-assets/scripts/`).
4. **Sẵn sàng Web & Mobile:**
   - Xuất ảnh PNG nén hợp lý, tránh texture khổng lồ >2048x2048px cho game Web/Mobile để không giật lag trình duyệt.
