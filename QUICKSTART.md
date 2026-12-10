# QUICKSTART — 15 phút đầu tiên

> Dành cho người mới mở vault lần đầu. Mục tiêu: có một project game chạy được, có tài liệu,
> có test, trước khi đọc bất kỳ playbook nào.
>
> **Cần prompt ngay?** Mở `prompts/SKILL_PROMPTS.html` — nhập ngữ cảnh, chọn công cụ, prompt hiện bên dưới để copy.

## 0. Chuẩn bị (5 phút)

| Cần | Kiểm tra | Nếu thiếu |
| :--- | :--- | :--- |
| Git | `git --version` | https://git-scm.com |
| PowerShell 5.1+ | `$PSVersionTable.PSVersion` | Có sẵn trên Windows |
| Engine | Godot 4.7.x (khuyến nghị) | https://godotengine.org/download |
| Blender 5.2 LTS (nếu làm 3D) | `blender --version` | https://www.blender.org/download |
| Python 3.10+ (nếu dùng tool i18n) | `python --version` | https://python.org |

- Godot: cài **export templates** cùng version nếu muốn export (Editor → Manage Export Templates).
- Blender: thêm vào PATH để chạy script headless, hoặc dùng Blender MCP.

## 1. Lấy upstream + kiểm tra vault (2 phút)

```powershell
cd <đường-dẫn-vault>
powershell -ExecutionPolicy Bypass -File .\scripts\00-fetch-upstream.ps1
powershell -ExecutionPolicy Bypass -File .\scripts\05-verify-vault.ps1
```

`00` chỉ cần chạy lần đầu (hoặc khi clone máy mới). `05` phải in **FAIL: 0**; nếu không, sửa theo gợi ý.

## 2. Tạo project (1 phút)

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\02-provision-project.ps1 `
  -ProjectPath "C:\...\ten-game" -Engine godot4 -Dimension 2d -Genre platformer
```

- `-Dimension 2d | 3d | both` — quyết định skill 2D/3D và tool Blender có được copy hay không.
- `-Engine godot4 | unity6 | phaser`.
- Script **không ghi đè** file đã có, nên chạy lại an toàn.

## 3. Mở project và chạy thử (3 phút)

```powershell
cd C:\...\ten-game
godot --path .              # mở editor, bấm F5
godot --headless --path . --script res://tests/test_runner.gd
```

- Nếu test runner báo `TEST_RUNNER: OK` là skeleton ổn.
- Đọc `AGENTS.md` của project (không phải của vault) — đó là luật làm việc trong project.

## 4. Phiên AI đầu tiên (4 phút)

1. Mở project làm workspace.
2. Chạy prompt `prompts/01-gdd-and-vertical-slice.md` — AI điền `docs/GDD.md`, bạn duyệt.
3. Chạy `prompts/02-write-feature-spec.md` cho tính năng đầu tiên.
4. Chạy `prompts/03-vibe-code-with-mcp.md` để code + test + chụp ảnh.
5. Trước khi phiên kết thúc: cập nhật `.agents/CURRENT_TASK.md` và commit.

## 5. Làm asset (khi cần)

- 2D: `prompts/08-2d-art-pipeline.md`.
- 3D: `prompts/04-3d-art-pipeline.md`; QA asset bằng:
  ```powershell
  blender --background --factory-startup --python-exit-code 1 `
    --python tools/blender/validate_asset.py -- `
    --input assets/3d/prop.glb --max-tris 3000 --height 1.8 --require-collider
  ```
- Ghi license vào `docs/ASSET_CREDITS.md`; chốt style trong `docs/STYLE_BIBLE.md` trước khi làm hàng loạt.

## 6. Trước khi commit/push

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\05-verify-vault.ps1   # trong vault
git add -A; git commit -m "feat: ..."                                    # trong project
```

## Đọc tiếp (chọn 1)

| Bạn đang muốn | Đọc |
| :--- | :--- |
| Hiểu toàn bộ vault | `MASTER_ROUTER.md` |
| Cài đặt/ cập nhật chi tiết | `SETUP_AND_UPDATE_GUIDE.md` |
| Làm game Godot | `playbooks/PLAYBOOK_GODOT4.md` |
| Làm game Unity | `playbooks/PLAYBOOK_UNITY6.md` |
| Làm game web | `playbooks/PLAYBOOK_PHASER.md` |
| Kinh nghiệm đã đúc kết | `LESSONS_LEARNED.md` |

## Lỗi thường gặp

| Lỗi | Cách sửa |
| :--- | :--- |
| `godot` không nhận | Thêm thư mục chứa `Godot_v4.x.exe` vào PATH hoặc dùng đường dẫn đầy đủ |
| Export báo "No export template" | Editor → Manage Export Templates → Download and Install (đúng version) |
| Blender script không chạy | Dùng `--background --python-exit-code 1`; kiểm tra version 5.x |
| `05-verify-vault` báo link gãy | Sửa đường dẫn tương đối trong file markdown được chỉ ra |
| Provision báo thiếu upstream | Chạy `scripts/00-fetch-upstream.ps1` |
