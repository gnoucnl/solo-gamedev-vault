# 3D Art Direction & QA

## 1. Style bible (1 trang, duyệt trước khi làm asset)

- **3 tính từ:** ví dụ "low-poly, ấm, hơi cổ tích".
- **Palette:** 5–7 màu chính + 1 màu nhấn; ghi hex.
- **Silhouette:** nhân vật/prop phải nhận ra khi chỉ nhìn bóng đen.
- **Tỷ lệ:** đầu/thân, chiều cao world (1 unit = 1m), phong cách phóng đại.
- **Vật liệu:** matte hay kim loại? roughness chung? có outline/toon không?
- **Ánh sáng:** 1 hướng chính + fill; ấm/lạnh; sương mù xa.
- **Quy tắc chi tiết:** mức độ chi tiết tối đa ở khoảng cách nào; không thêm chi tiết không thấy.

> Nếu asset không khớp 3 tính từ + palette, trả lại dù mesh đẹp.

## 2. Ngân sách 3D (solo, PC/Web/Mobile)

| Loại | Tris | Texture | Material | Ghi chú |
| :--- | :--- | :--- | :--- | :--- |
| Prop nhỏ | 200–1.500 | 256–512 | 1 | dùng atlas |
| Prop chính | 1.000–5.000 | 512–1.024 | 1–2 | LOD nếu lặp |
| Nhân vật | 2.000–12.000 | 1.024–2.048 | 1–3 | Web/Mobile < 6.000 |
| Boss/hero | 8.000–30.000 | 2.048–4.096 | 2–4 | chỉ PC/console |
| Environment kit | 500–3.000/module | 1.024 atlas | 1 | snap grid |

- Tổng texture trong scene: ưu tiên atlas; tránh nhiều texture 4K rời.
- Mỗi material = thêm draw call; gộp khi có thể.

## 3. QA checklist trước khi duyệt asset

**Hình học**
- [ ] Đúng tỷ lệ (nhân vật ~1.8m; prop đúng mét).
- [ ] Origin ở tâm đáy (đặt sàn) hoặc tâm khối (vật bay).
- [ ] Không có đỉnh trùng, mặt thủng, normal ngược.
- [ ] Không có chi tiết lơ lửng/rời không cần thiết.
- [ ] Đã Apply Transform (scale = 1, rotation = 0).

**UV & texture**
- [ ] Có UV, không chồng đè ngoài ý muốn.
- [ ] Texture đúng ngân sách, không 4K cho prop nhỏ.
- [ ] PBR: base color, normal, roughness/metallic (nếu dùng).
- [ ] Màu đúng palette, không bị ám màu do color space.

**Engine**
- [ ] Import `.glb` +Y Up không lỗi.
- [ ] Collision `-col` hoặc shape riêng; không dùng mesh chi tiết làm collider.
- [ ] Thử ở khoảng cách gameplay, không chỉ zoom cận.
- [ ] Có LOD nếu asset lặp nhiều.
- [ ] Không vượt draw call/texture budget của scene.

**Rig & animation (nếu có)**
- [ ] Rig đúng loại (biped/quadruped), không kẹt ngón/tay.
- [ ] Skin weight không rách ở vai/hông/đầu gối.
- [ ] Animation loop mượt, root motion đúng.
- [ ] Export animation vào `.glb` và test trong engine.
- [ ] T-pose/A-pose sạch trước khi rig.

## 4. Lỗi thường gặp

- **Mix style:** asset AI realistic + low-poly + pixel → rối mắt. Giải: shader/toon chung + palette + silhouette.
- **Quá nhiều material:** mỗi mảnh một material → draw call tăng. Giải: atlas + gộp material.
- **Poly cao không cần thiết:** decimate/retopo trước khi import.
- **Sai tỷ lệ:** đặt cạnh hộp 1.8m để kiểm tra.
- **Pivot sai:** nhân vật lơ lửng hoặc xuyên sàn.
- **Normal ngược:** mặt tối đen trong engine; recalc outside.
- **Texture bị mờ:** color space sai hoặc filter; kiểm tra import.

## 5. Godot 4.7+ notes

- **AreaLight3D** cho đèn chữ nhật (màn hình, cửa sổ, biển) — không cần emissive + GI giả.
- **HDR output** hỗ trợ Windows/macOS/iOS/visionOS/Linux Wayland; test trên màn SDR trước.
- **WorldEnvironment**: Glow/Bloom nhẹ, Fog xa, Ambient hài hòa; đừng lạm dụng bloom.
- **Toon/Rim/Outline**: dùng chung một shader cho mọi asset để đồng bộ.
- **Nearest-neighbor 3D scaling**: hữu ích cho retro; không ảnh hưởng 2D.
- **Vertex snapping + MeshLibrary editor**: dựng modular kit nhanh hơn.

## 6. Gate duyệt

1. **Gate 0 — Concept:** style bible + palette + silhouette duyệt.
2. **Gate 1 — Blockout:** đúng tỷ lệ, không cần texture.
3. **Gate 2 — Asset:** QA hình học + UV + engine import.
4. **Gate 3 — Final:** rig/animation/LOD + duyệt trong scene thật.
