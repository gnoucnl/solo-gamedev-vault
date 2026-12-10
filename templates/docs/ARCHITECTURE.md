# Architecture — [Tên game]

> Cập nhật khi cấu trúc thay đổi. Mục tiêu: AI/người mới hiểu nhanh mà không quét cả repo.

## 1. Tổng quan

- Engine/version:
- Ngôn ngữ:
- Nền tảng:
- Scene khởi động:

## 2. Cấu trúc thư mục

```text
project/
├─ scenes/        # scene chính, level
├─ scripts/       # code gameplay
├─ assets/        # 2d, 3d, audio, ui
├─ tests/         # test headless
├─ docs/          # GDD, roadmap, release
├─ specs/         # spec tính năng
└─ .agents/       # skill, current task
```

## 3. Hệ thống chính

| Hệ thống | File/scene | Trách nhiệm | Phụ thuộc |
| :--- | :--- | :--- | :--- |
| Game state | | | |
| Input | | | |
| Save | | | |
| Audio | | | |
| UI | | | |

## 4. Luồng dữ liệu

- Input → Action → Gameplay → State → UI/Audio.
- Save ghi từ State, không đọc trực tiếp node runtime.

## 5. Quy ước

- Đặt tên:
- Signal/event:
- Nhóm node:
- Autoload/singleton:

## 6. Quyết định quan trọng (ADR ngắn)

| Ngày | Quyết định | Lý do | Hệ quả |
| :--- | :--- | :--- | :--- |
| | | | |

## 7. Điểm nợ kỹ thuật

-
-

## 8. Toolchain versions

| Tool | Version | Ghi chú |
| :--- | :--- | :--- |
| Engine | | |
| Blender | | 5.2 LTS / 5.3 |
| AI 3D (nếu dùng) | | TRELLIS.2 / Meshy / Tripo / Hunyuan |
| MCP for Blender | | 2.4.x |
| Godot MCP | | |
| CI runner | | |

> Ghi version thực tế mỗi lần đổi; script/asset có thể lệch API giữa Blender 4.x và 5.x.
