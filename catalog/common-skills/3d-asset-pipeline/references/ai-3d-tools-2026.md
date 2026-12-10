# AI 3D Tools & Licensing (cập nhật 2026-12)

> Bảng này chỉ để **chọn đúng công cụ**, không phải lời khuyên pháp lý. Giá/version thay đổi nhanh; ghi lại version bạn dùng trong `docs/ARCHITECTURE.md`.

## 1. Chọn nhanh theo mục tiêu

| Mục tiêu | Ưu tiên | Lý do |
| :--- | :--- | :--- |
| Prop/modular kit đơn giản | **CC0 kit** (Kenney, Quaternius, Poly Pizza) hoặc **bpy procedural** | Nhanh, sạch lưới, đúng tỷ lệ |
| Prop tĩnh có chi tiết | **TRELLIS.2** (self-host) hoặc **Meshy/Tripo** | Ảnh → mesh có PBR; vẫn cần dọn |
| Nhân vật low/mid-poly vào engine | **Tripo P2.0/v3.5** hoặc **Meshy Smart Topology** | Có kiểm soát face count/quad, auto-rig |
| Hero character/prop | Thuê artist hoặc **Rodin/Meshy** + retopo tay | AI chưa đủ kiểm soát cho tài sản chính |
| Nhân vật cần animation nhanh | **Meshy** (rig + 600+ motion) hoặc **Mixamo/AccuRIG** | Rig sẵn, retarget được |
| 0đ, không muốn trả phí | **TRELLIS.2** (MIT) + Blender cleanup | Open weights, dùng thương mại được |
| Cảnh lớn/walkable | **Hunyuan World** hoặc modular kit, không dùng AI object | Object AI không tối ưu cho scene lớn |

## 2. Bảng công cụ (12/2026)

| Công cụ | Kiểu | Điểm mạnh | Giới hạn cần biết |
| :--- | :--- | :--- | :--- |
| **TRELLIS.2-4B** (Microsoft) | Open weights, MIT | Image-to-3D, PBR, 512–1536³, topology phức tạp; ComfyUI native từ 8/2026 | Cần ~24 GB VRAM; vẫn cần retopo/UV/QA; không rig |
| **Hunyuan3D 2.1** (Tencent) | Open weights | PBR, self-host; ~10 GB shape / 21 GB texture / 29 GB cả hai | License **loại trừ EU, UK, Hàn Quốc** (kể cả output); không rig |
| **Hunyuan3D 3.x** (hosted) | API/trang chủ | 3.0: tới 1.5M face, 8K PBR; 3.6 mới hơn; **PolyGen 3.0** (12/2026): quad low/mid-poly, ~15s, tới 60k face | Trả credit; license/term theo Tencent; không có weights 3.x |
| **Meshy 7.5** | Hosted + API + MCP | Smart Topology, texture, rigging + 600+ motion; free tier CC BY 4.0 | Free phải credit; **Meshy 7 ngừng tạo 3D 31/12/2026** → dùng 7.5; rig chủ yếu biped |
| **Tripo v3.5 / P2.0** | Hosted + API + MCP/CLI | Quad/low-poly, auto-rig nhiều loại (biped, quadruped...), giá theo model | Free tier **phi thương mại**; kiểm tra quyền output |
| **Rodin (Hyper3D)** | Hosted | Hero prop chi tiết, kiểm soát hình dạng | Giá cao hơn; không phải lựa chọn cho số lượng lớn |
| **Sloyd** | Hosted | Rig/animation, parametric | Free chỉ personal use |

## 3. Quy tắc license (bắt buộc)

- **Free tier ≠ dùng thương mại.** Meshy free = CC BY 4.0 (phải credit); Tripo free = non-commercial; Sloyd free = personal.
- **Hunyuan3D 2.1** không dùng được ở EU/UK/Hàn Quốc theo license cộng đồng; kiểm tra trước khi ship.
- **TRELLIS.2** là MIT, nhưng vẫn phải kiểm tra quyền của ảnh đầu vào và asset xuất ra.
- **AI output** có thể không được bảo hộ bản quyền ở một số nước; đừng dựa vào AI để tạo tài sản nhận diện thương hiệu.
- Lưu lại: tool, version, prompt/ảnh gốc, ngày, license, điều khoản. Ghi vào `docs/ASSET_CREDITS.md`.

## 4. MCP & Blender 5.x

- **Blender 5.3** (11/2026) là bản mới; **5.2 LTS** ổn định cho production. Blender 5.0 đổi color management, FBX importer, bỏ Collada — test lại script trước khi batch.
- **MCP for Blender 2.4.1** (12/2026): GPL-3.0, 12 tool, có `look`, `generate_3d`, `search_assets`, `import_asset`, `get_guide`, safe mode. `generate_3d` có thể tự dùng generator trả phí trước → chỉ dùng khi bạn đồng ý/key riêng.
- **Blender Lab MCP 1.0.3** (chính thức): 26 tool, tối giản, cần Blender 5.1+, **không** tạo asset; phù hợp đọc scene/sửa Python an toàn hơn.
- Cả hai chạy Python do AI viết trong Blender. Luôn backup `.blend`, dùng thư mục test, cân nhắc VM; đừng chạy trên file gốc không backup.
- Tool cũ đã đổi tên: `get_viewport_screenshot` → `look`; `search_polyhaven_assets`/`search_sketchfab_models`/`search_polypizza_models` → `search_assets`; `download_*` → `import_asset`; `generate_hunyuan3d_model`/`generate_tripo_model`... → `generate_3d`.

## 5. Pipeline khuyến nghị cho solo

```text
Concept 2D (duyệt)
  → chọn nguồn: CC0 kit / bpy procedural / AI image-to-3D
  → Blender cleanup: merge, normals, decimate/retopo, UV, origin, -col
  → look 2–3 góc + QA checklist
  → rig (nếu cần): Mixamo/AccuRIG/Rigify hoặc rig có sẵn của Tripo/Meshy
  → export GLB +Y Up, test import Godot/Unity
  → LOD + collision + material budget
  → duyệt cuối
```

## 6. Khi nào **không** nên dùng AI 3D

- Nhân vật chính xuất hiện cận mặt trong cutscene.
- Asset cần animation tay chính xác (võ thuật, facial).
- Tài sản nhận diện thương hiệu/logo.
- Cảnh lớn cần tối ưu draw call, occlusion, navmesh.
- Khi bạn chưa có quy trình retopo/QA — AI chỉ tạo base mesh, không tạo game asset hoàn chỉnh.
