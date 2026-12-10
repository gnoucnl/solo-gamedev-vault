# Style Bible

> Một trang duy nhất. Mọi asset phải khớp file này; không khớp thì trả lại dù mesh/ảnh đẹp.
> Điền xong **trước khi** làm asset đầu tiên. Cập nhật khi art direction đổi (hiếm).

## 1. Định vị

- **Tên game:**
- **Thể loại:**
- **Cảm xúc mục tiêu:** người chơi phải cảm thấy gì trong 30 giây đầu?
- **3 tính từ:** ví dụ `low-poly, ấm áp, hơi cổ tích`
- **Tham chiếu (3–5 game/ảnh):** ghi rõ *học gì* ở từng tham chiếu (màu? silhouette? ánh sáng?)

## 2. Palette

| Vai trò | Màu | Hex | Dùng ở đâu |
| :--- | :--- | :--- | :--- |
| Chính | | `#RRGGBB` | nhân vật, vật thể tương tác |
| Phụ | | `#RRGGBB` | môi trường, nền |
| Nhấn | | `#RRGGBB` | UI, item quan trọng, cảnh báo |
| Nguy hiểm | | `#RRGGBB` | địch, damage |
| An toàn | | `#RRGGBB` | heal, checkpoint |

- Không dùng quá **7 màu** trong một scene.
- UI dùng palette riêng nhưng cùng tông.

## 3. Hình khối & Silhouette

- **Silhouette test:** tô đen asset — có nhận ra ngay không? Nếu không, sửa dáng.
- **Tỷ lệ:** đầu/thân, tay/chân dài ngắn, phóng đại bao nhiêu?
- **Bo góc:** sắc cạnh (stylized cứng) hay bo tròn (mềm)?
- **Mức chi tiết:** chi tiết nhỏ nhất được phép ở kích thước nào trên màn hình?

## 4. Tỷ lệ thế giới

- **1 unit = 1 mét.**
- Nhân vật người cao: `1.8 m` (ghi rõ nếu stylized khác).
- Cửa: `2.1 m`. Bậc thang: `0.18 m` cao, `0.3 m` sâu.
- Prop cầm tay: ghi kích thước thật để không lệch giữa các asset.

## 5. Vật liệu & Shader

- **Phong cách:** PBR thật / stylized / toon / unlit?
- **Roughness chung:** ví dụ `0.6–0.9` cho hầu hết bề mặt.
- **Kim loại:** có dùng không, ở đâu?
- **Outline:** có/không, độ dày (px), màu.
- **Rim light:** có/không.
- **Quy tắc:** mọi asset đi qua **cùng một shader template** để đồng bộ.

## 6. Ánh sáng & Môi trường

- **Hướng sáng chính:** ví dụ nắng chếch 45° từ trên phải.
- **Màu nắng / màu bóng:** ấm/lạnh cụ thể.
- **Ambient:** cường độ, màu.
- **Fog/Sương:** có/không, khoảng cách bắt đầu, màu.
- **Bloom/Glow:** nhẹ hay không; đừng lạm dụng.
- **Skybox/HDRI:** dùng cái nào.

## 7. UI & Typography

- **Font chính / font số:** tên + license (phải cho phép nhúng game).
- **Cỡ chữ tối thiểu:** `16 px` ở 1080p (test trên Steam Deck / mobile).
- **Bo góc, viền, đổ bóng UI:**
- **Icon style:** dày nét, đổ bóng, màu nền?
- **Ngôn ngữ:** chừa chỗ text dài +30–50% (xem `ui-localization.md`).

## 8. Âm thanh (tóm tắt)

- **SFX:** dày/mỏng, có reverb không?
- **Nhạc:** thể loại, tempo, nhạc cụ chính.
- Chi tiết ở `production-disciplines/references/audio.md`.

## 9. Ngân sách kỹ thuật

| Loại | Tris | Texture | Material |
| :--- | ---: | ---: | ---: |
| Prop nhỏ | | | 1 |
| Prop chính | | | 1–2 |
| Nhân vật | | | 1–3 |
| Boss/hero | | | 2–4 |
| Module môi trường | | | 1 |

- Ngân sách chi tiết: `3d-asset-pipeline/references/art-direction-qa.md`.

## 10. Quy tắc duyệt

Asset bị trả lại nếu:
- [ ] Không khớp 3 tính từ hoặc palette.
- [ ] Không nhận ra silhouette khi tô đen.
- [ ] Sai tỷ lệ mét.
- [ ] Vượt budget tris/texture/material.
- [ ] Dùng style khác (realistic lẫn low-poly, pixel lẫn vector) mà không có lý do.
- [ ] Không ghi license vào `docs/ASSET_CREDITS.md`.

## 11. Ngoại lệ đã duyệt

| Asset | Ngoại lệ | Lý do | Ngày duyệt |
| :--- | :--- | :--- | :--- |
| | | | |
