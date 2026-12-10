# Steamworks Integration — Godot 4 (và ghi chú Unity/Web)

> Checklist phát hành Steam nằm ở `STEAM_CHECKLIST.md`. File này là **phần code**: nối Steam API
> để có achievement, cloud save, rich presence, overlay. Không bắt buộc cho bản demo/itch.io.

## 1. Chọn thư viện

| Engine | Thư viện | Ghi chú |
| :--- | :--- | :--- |
| Godot 4.x | **GodotSteam** (GDExtension) | Phổ biến nhất; phải khớp version Godot (4.7.x) và có build riêng cho editor + export template |
| Godot 4.x | **Steamworks plugin chính thức của GodotSteam** trên AssetLib | Kiểm tra version trước; lệch minor có thể crash |
| Unity 6 | **Steamworks.NET** hoặc **Facepunch.Steamworks** | Steamworks.NET bám sát API gốc, nhiều ví dụ |
| Web/Phaser | — | Steam không hỗ trợ Web build; chỉ upload bản desktop |

**Quan trọng:** GodotSteam yêu cầu **export template riêng** (đã build kèm Steam). Editor thường không chạy được addon — test bằng build thật hoặc bản GodotSteam editor.

## 2. Khởi tạo (Godot 4)

```gdscript
# autoload: SteamManager.gd
extends Node

var steam_ready := false

func _ready() -> void:
    if not Engine.has_singleton("Steam"):
        push_warning("Steam singleton không có — bản build không kèm GodotSteam.")
        return
    var init := Steam.steamInitEx()
    steam_ready = init["status"] == 0
    if not steam_ready:
        push_warning("Steam init lỗi: %s" % init["verbal"])
        return
    Steam.unlockAchievement("ACH_FIRST_LAUNCH")  # test nhanh
    print("Steam user: %s" % Steam.getPersonaName())

func _process(_delta: float) -> void:
    if steam_ready:
        Steam.run_callbacks()
```

- Gọi `steamInitEx()` **một lần**, ở autoload, trước khi scene chính load.
- Luôn có **fallback** khi không có Steam (bản itch.io, bản dev) — đừng để game crash.
- `run_callbacks()` mỗi frame, nếu không achievement/overlay sẽ treo.

## 3. Achievement & Stat

```gdscript
func unlock(api_name: String) -> void:
    if not steam_ready:
        return
    Steam.unlockAchievement(api_name)

func add_kill() -> void:
    if not steam_ready:
        return
    Steam.setStatInt("STAT_KILLS", Steam.getStatInt("STAT_KILLS") + 1)
    Steam.storeStats()
```

- Tên achievement/stat phải **tạo trước trên Steamworks Partner site**, khớp từng ký tự.
- Achievement nên unlock ở **server-authoritative hoặc event rõ ràng**, không unlock trong `_process`.
- Có achievement ẩn: đặt `Hidden` trên partner site, đừng đưa vào UI.

## 4. Cloud Save

```gdscript
const SAVE_PATH := "user://save.json"

func save_game(data: Dictionary) -> void:
    var f := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
    f.store_string(JSON.stringify(data))
    f.close()
    if steam_ready:
        Steam.fileWrite(SAVE_PATH, FileAccess.get_file_as_bytes(SAVE_PATH))

func load_game() -> Dictionary:
    if steam_ready and Steam.fileExists(SAVE_PATH):
        var bytes := Steam.fileRead(SAVE_PATH)
        if bytes.size() > 0:
            return JSON.parse_string(bytes.get_string_from_utf8())
    if FileAccess.file_exists(SAVE_PATH):
        return JSON.parse_string(FileAccess.get_file_as_string(SAVE_PATH))
    return {}
```

- **Xung đột cloud vs local:** so sánh timestamp/version, đừng ghi đè mù. Save phải có `version` + migrate (xem `production-disciplines/references/save-settings.md`).
- Đặt **quota** cho file cloud (Steam mặc định giới hạn theo game, thường vài trăm MB).
- Test: chơi trên máy A → thoát → mở máy B (hoặc xoá local save) → cloud phải khôi phục.

## 5. Steam Deck & overlay

- Overlay: bật `SteamAPI_Init` trước khi tạo cửa sổ game; test bằng **Steam Deck** hoặc Big Picture.
- Deck: kiểm tra game có trong **Steam Deck Verified** checklist — font ≥ 16px, gamepad-only chơi được, không cần bàn phím.
- Độ phân giải 1280×800; UI phải co giãn (xem `ui-localization.md`).
- Không chặn `SteamAPI_RunCallbacks` khi pause.

## 6. Checklist trước khi bật Steam

- [ ] App ID đã tạo, build đã upload bằng `steamcmd`/SteamPipe.
- [ ] `steam_appid.txt` chỉ dùng khi dev, **không** đóng gói vào build (hoặc đặt đúng cách).
- [ ] Achievement/stat đã publish trên partner site, không còn draft.
- [ ] Test trên tài khoản **không phải admin** của app.
- [ ] Có fallback khi Steam không chạy (chơi offline, itch.io build).
- [ ] Save có version + migrate; cloud conflict xử lý rõ.
- [ ] Overlay hoạt động trong build thật (không chỉ editor).
- [ ] Đã đọc lại `STEAM_CHECKLIST.md` và `LEGAL_CHECKLIST.md`.

## 7. Lỗi thường gặp

| Triệu chứng | Nguyên nhân thường gặp |
| :--- | :--- |
| `Steam singleton không có` | Dùng Godot thường thay vì bản GodotSteam, hoặc export template không kèm Steam |
| Achievement không unlock | Chưa `storeStats()`, tên API sai, hoặc achievement còn draft trên partner site |
| Game crash khi mở overlay | Callback không chạy, hoặc init sai thứ tự |
| Cloud save mất | Ghi local trước khi Steam sync xong; thiếu xử lý conflict |
| Build chạy nhưng Steam không nhận | Thiếu `steam_appid.txt` khi dev, hoặc chạy ngoài Steam client |
