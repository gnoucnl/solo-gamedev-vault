# Performance Profiling & Optimization

## 1. Đo trước

- **Frame time** (ms), không chỉ FPS: 60 FPS = 16.6 ms; 30 FPS = 33.3 ms.
- Ghi baseline ở cảnh nặng nhất (nhiều enemy/VFX/particle), không phải cảnh menu.
- Công cụ:
  - Godot: Debugger → Profiler, Monitor, `Performance.get_monitor()`.
  - Unity: Profiler (CPU/GPU/Memory), Frame Debugger.
  - Web/Phaser: Chrome DevTools Performance + Rendering (FPS meter, paint flashing).
- Ghi lại: FPS trung bình, 1% low, draw call, triangle, texture memory, load time.

## 2. Ngân sách tham khảo

| Nền tảng | FPS mục tiêu | Draw call | Ghi chú |
| :--- | :--- | :--- | :--- |
| PC indie 2D | 60 | < 300 | dư địa lớn |
| PC indie 3D | 60 | < 1.000–2.000 | tùy shader |
| Web/itch | 60 | < 100–200 | CPU/JS thường là bottleneck |
| Mobile tầm trung | 30–60 | < 150 | texture + fillrate |

- Build debug **không** dùng để đo hiệu năng; luôn đo trên build release.

## 3. Các nguyên nhân phổ biến

- Cấp phát trong `_process`/`Update` (new object, string concat, LINQ, GetComponent mỗi frame).
- Load scene/asset đồng bộ giữa gameplay → stutter.
- Quá nhiều node/GameObject nhỏ; gộp bằng tilemap, batching, pooling.
- Shader/transparency overdraw; particle quá dày.
- Texture chưa nén, kích thước lớn hơn cần; atlas rời rạc.
- Physics: quá nhiều body, va chạm phức tạp, raycast mỗi frame.
- Garbage collection (Unity/C#): giật theo chu kỳ.

## 4. Thứ tự tối ưu

1. Bỏ việc không cần làm (tắt update khi off-screen, LOD, giảm tần suất AI).
2. Pooling cho đạn/particle/enemy.
3. Atlas + nén texture + giảm resolution.
4. Batching/GPU instancing.
5. Giảm draw call/shader phức tạp.
6. Chỉ sau đó mới micro-optimize code.

## 5. Load time

- Hiển thị loading screen có tiến trình; không treo đen.
- Load cảnh lớn bằng async + `ResourceLoader.load_threaded_request` (Godot) / Addressables (Unity).
- Nén build; bỏ asset không dùng.

## 6. Checklist

- [ ] Có baseline trước khi sửa.
- [ ] Có số đo sau khi sửa (ảnh profiler/log).
- [ ] Không có cấp phát lớn trong vòng lặp frame.
- [ ] 1% low không tụt quá xa FPS trung bình.
- [ ] Load lần đầu < ngưỡng bạn đặt (ví dụ web < 10s).
- [ ] Test trên máy yếu nhất trong mục tiêu, không chỉ máy dev.

## 7. Engine notes (Godot 4.7+)

- **Nearest-neighbor 3D resolution scale** cho retro; không ảnh hưởng 2D.
- **HDR output** có thể tốn fillrate; test trên màn SDR và GPU yếu.
- **AreaLight3D** rẻ hơn emissive + GI giả cho đèn chữ nhật, nhưng vẫn cần đo.
- **Asset Store** tải asset nền, nhưng vẫn kiểm tra dung lượng/texture trước khi import.
