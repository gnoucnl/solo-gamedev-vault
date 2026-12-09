# Kế hoạch dự phòng AI Cloud 100% Miễn phí (Khi cạn Quota Antigravity)

Vì bạn sử dụng AI Cloud (và máy có RAM 16GB / VRAM 8GB nên không cần ép chạy LLM nặng local), đây là cách chuyển tiếp mượt mà sang các Cloud Free Tier khác mà không bị ngắt mạch làm game.

---

## 1. Quy trình "Chuyển giao phiên" không mất ngữ cảnh (30 giây)
Trước khi hết sạch quota (hoặc khi chuyển từ Antigravity sang VS Code + Cline/Continue):
1. Chạy Prompt số `prompts/07-quota-handoff.md` để AI tóm tắt ngắn gọn tình trạng hiện tại vào file `.agents/HANDOFF.md`.
2. Đảm bảo đã `git commit` tất cả phần code đang chạy tốt.
3. Mở công cụ dự phòng (VS Code + **Cline** hoặc **Continue.dev**), yêu cầu nó đọc `AGENTS.md` + `.agents/HANDOFF.md` + `docs/GDD.md` + file `specs/` đang làm dở.

---

## 2. 3 Nguồn Cloud API Miễn Phí (0đ, Không cần thẻ tín dụng)

| Nền tảng | Mạnh nhất ở đâu | Giới hạn gói Free | Cách lấy & gắn vào Cline / Continue.dev |
| :--- | :--- | :--- | :--- |
| **1. Google AI Studio (Gemini Flash)** | **Context siêu lớn (tới 1M+ token)** — đọc cả folder log, code, GDD mượt nhất | Giới hạn RPM (request/phút) & RPD theo project *(lưu ý: free tier có thể được dùng cải thiện model)* | Tạo API key miễn phí tại `aistudio.google.com` → chọn Provider `Google Gemini` trong Cline / Continue.dev |
| **2. GroqCloud** | **Tốc độ phản hồi cực nhanh**, hợp sửa lỗi nhỏ, viết hàm đơn lẻ, autocomplete | Giới hạn nghiêm ngặt số request/phút và ngày theo từng model | Tạo API key tại `console.groq.com` → chọn OpenAI-compatible / Groq (`llama` / `qwen` series) |
| **3. OpenRouter (`:free` models)** | **1 API key thử nhiều model mở** (Qwen, Llama, Mistral có hậu tố `:free`) | Khoảng ~20 RPM và ~50 request/ngày với gói \$0 (đôi khi kẹt giờ cao điểm) | Tạo key tại `openrouter.ai` → Base URL `https://openrouter.ai/api/v1` → chọn model có đuôi `:free` |

---

## 3. Tùy chọn Local Offline (Khi mất mạng hoặc cạn mọi quota Cloud)
Với máy **RAM 16GB, VRAM 8GB**, bạn vẫn có thể cài **Ollama** làm phương án dự phòng khẩn cấp cho tab-autocomplete hoặc hỏi đáp code nhẹ (ví dụ model cỡ vừa như `gemma4:12b` hoặc các model coder 7B–12B vừa khít 8GB VRAM / 16GB RAM), gắn vào **Continue.dev** trong VS Code. Nhưng khi có mạng, ưu tiên dùng **Antigravity + Google AI Studio / Groq / OpenRouter** để AI thông minh hơn hẳn và máy không bị nóng khi đang mở đồng thời Godot + Blender.
