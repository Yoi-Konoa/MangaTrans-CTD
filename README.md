# MangaTrans CTD — Windows Manga Overlay Translator

Translate manga and comics while reading on Windows. MangaTrans CTD detects speech bubbles locally with **Comic Text Detector (ONNX)** on CPU, then translates with **Gemini or Groq**. It also offers optional **local Tesseract OCR**, so OCR-only scans stay on your device.

[![Latest release](https://img.shields.io/github/v/release/Yoi-Konoa/MangaTrans-CTD?label=download)](../../releases/latest)
[![MIT License](https://img.shields.io/github/license/Yoi-Konoa/MangaTrans-CTD)](LICENSE)

**Windows x64 · No dedicated GPU required · PySide6 + QML**

Công cụ dịch manga/comic trực tiếp trên màn hình Windows. Ứng dụng nhận diện bóng thoại offline bằng **Comic Text Detector (ONNX)** chạy CPU, dịch qua **Gemini/Groq**, và có OCR local tùy chọn bằng **Tesseract**.

## Quick start (English)

1. Download **`MangaTransCTD-Windows-x64.zip`** from [Releases](../../releases/latest) and extract the complete folder.
2. Run **`MangaTransCTD.exe`**, open **API & dịch**, add a Gemini and/or Groq API key, then save and test the connection.
3. Open **Không gian dịch**, press **Bắt đầu** (or `Alt + Q`) to select the manga area, then press `Alt + W` or middle-click to translate.

The Tesseract installation is only needed for **Local OCR** mode. Bubble detection and cloud translation work without Tesseract.

---

## Tính năng chính

- **Nhận diện bóng thoại offline (CPU):** Dùng `comic-text-detector.onnx` qua OpenCV DNN CPU, hỗ trợ đọc model từ đường dẫn Unicode/tiếng Việt mà không cần GPU rời.
- **Lọc Furigana & gộp bóng thoại dọc:** Tối ưu cho chữ dọc tiếng Nhật, giữ nguyên bóng thoại dọc hẹp và gộp cụm thoại theo thứ tự đọc (`auto`, `rtl`, `ltr`).
- **Hỗ trợ song song Gemini & Groq API:** Tự động đo độ trễ, hiển thị cảnh báo lỗi rõ ràng và chuyển sang API dự phòng khi một bên bị nghẽn/lỗi.
- **Chế độ đọc 1 tay (chuột giữa):** Dùng Windows hook (`WH_MOUSE_LL`) tạm thay thế nút chuột giữa trong cửa sổ truyện (chừa vùng thanh tab phía trên); có nút bật/tắt ngay trên giao diện **Không gian dịch**.
- **Khóa thông minh theo tên trang đọc truyện (Whitelist tự động):** Tự tách tên site từ tiêu đề trình duyệt khi chọn vùng (`Alt + Q`) để giữ hoạt động khi sang chap/trang mới, tự ẩn overlay & trả lại chuột giữa khi chuyển sang tab/cửa sổ khác, đồng thời tự xóa overlay ngay khi đổi tiêu đề trang (hỗ trợ fallback HWND + tùy chỉnh `blocked_tabs` trong `config.json`).
- **4 chế độ hoạt động:**
  - *Đọc truyện thông minh* (Overlay trực tiếp lên khung thoại)
  - *Quét chữ* (OCR Local bằng Tesseract, không tốn quota API)
  - *Quét nhanh* (dịch vùng chọn, xuất vào tab Kết quả)
  - *Quét toàn màn hình* (màn hình chính)
- **Giao diện hiện đại & đa ngôn ngữ:** 24 ngôn ngữ nguồn/đích, 7 phong cách dịch, 14 chủ đề màu (PySide6 + QML, kèm hiệu ứng tuyết Christmas tùy chọn).
- **Nhật ký & thống kê phiên:** Tab **Nhật ký** hiển thị trực tiếp kèm giờ; toàn bộ log được ghi UTF-8 vào `%LOCALAPPDATA%\MangaTransCTD\runtime.log` (an toàn cả khi chạy `--noconsole`, tự ẩn API key thành `[REDACTED]`).

---

## Lưu trữ cấu hình & bảo mật API Key

- **API Key (Gemini / Groq):** Được lưu an toàn trong **Windows Credential Manager** thông qua thư viện `keyring` (`WinVaultKeyring`), **không** lưu dạng plaintext trong `config.json`.
- **Cấu hình chung (ngôn ngữ, theme, cỡ chữ, chế độ chuột giữa...):** `%LOCALAPPDATA%\MangaTransCTD\config.json`
- **File log:** `%LOCALAPPDATA%\MangaTransCTD\runtime.log`
- **Gói OCR Local (nếu dùng Tesseract):** `%LOCALAPPDATA%\MangaTransCTD\tessdata`

> Ảnh vùng thoại chỉ được gửi đến nhà cung cấp API khi dùng các chế độ dịch đám mây. Chế độ *Quét chữ (OCR Local)* xử lý hoàn toàn trên máy.

---

## Cài đặt nhanh (Windows x64)

1. Vào mục **[Releases](../../releases)** tải file **`MangaTransCTD-Windows-x64.zip`**.
2. Giải nén toàn bộ thư mục `MangaTransCTD` (đảm bảo giữ nguyên `comic-text-detector.onnx` và thư mục `_internal`).
3. Mở **`MangaTransCTD.exe`**.
4. Vào tab **API & dịch**, dán **Gemini API Key** và/hoặc **Groq API Key** → bấm **Lưu cấu hình** → **Test kết nối**.
5. Quay lại **Không gian dịch**, bấm **Bắt đầu** (hoặc `Alt + Q`) để chọn vùng đọc truyện, sau đó bấm `Alt + W` hoặc **chuột giữa** để dịch.

Nếu Windows báo thiếu thư viện Visual C++ hoặc ứng dụng không khởi động, hãy cài **[Microsoft Visual C++ Redistributable x64](https://aka.ms/vs/17/release/vc_redist.x64.exe)**.

**Tesseract OCR là tùy chọn:** chỉ cần cài khi muốn sử dụng chế độ *Quét chữ* hoàn toàn trên máy. Tesseract không bắt buộc để dùng nhận diện bóng thoại offline và dịch qua Gemini/Groq. Tesseract **không được đóng gói sẵn** trong file ứng dụng; bạn cần cài riêng:

1. Mở ứng dụng, vào **Không gian dịch** và chọn chế độ **Quét chữ (OCR Local)**.
2. Bấm **Cài Tesseract OCR** để mở [trang tải Tesseract cho Windows](https://github.com/UB-Mannheim/tesseract/wiki), rồi tải và cài đặt Tesseract.
3. Chọn ngôn ngữ nguồn trong ứng dụng và bấm **Tải gói OCR ngôn ngữ nguồn** (hoặc **Tải bộ Nhật · Việt · Anh**).

Sau khi cài Tesseract và tải gói ngôn ngữ tương ứng, bạn có thể dùng OCR Local. Chế độ này xử lý ảnh trên máy và không dùng quota API.

**Checksum bản phát hành `v1.0.0`:**

```text
SHA256  MangaTransCTD-Windows-x64.zip
f87493f7b8916c4cac4758dbc8146f38ab9ab287a31fcaa295011d54123e2020
```

---

## Phím tắt

| Phím tắt | Chức năng |
| :--- | :--- |
| `Alt + Q` | Chọn vùng màn hình cần dịch |
| `Alt + W` / Chuột giữa | Quét và dịch ngay |
| `Alt + S` | Tạm dừng / Tiếp tục (khôi phục chuột giữa mặc định) |
| `Alt + H` | Ẩn / Hiện chữ tiếng Việt đè lên |
| `Alt + Esc` | Thoát hoàn toàn ứng dụng |

---

## Chạy & đóng gói từ mã nguồn

**Yêu cầu:** Windows x64, Python 3.12+ x64, và Microsoft VC++ Redistributable x64.

1. **Tải model ONNX (không đính kèm trong git vì dung lượng lớn):**
   - Tải file **`comic-text-detector.onnx`** (~90 MB) từ mục **[Releases](../../releases)** (hoặc nguồn gốc `mayocream/comic-text-detector-onnx` trên HuggingFace).
   - Đặt file `comic-text-detector.onnx` nằm **cùng thư mục** với `manga_trans_gui_back.py`.
2. **Chạy trực tiếp từ mã nguồn:**
   - Nhấp đúp **`run_cpu.bat`** (tự tạo `.venv`, cài `requirements.txt` và chạy app).
3. **Đóng gói bản `.exe` (`--noconsole`) và `.zip`:**
   - Nhấp đúp **`build_cpu.bat`**. Kết quả xuất ra tại `dist\MangaTransCTD\` và `MangaTransCTD-Windows-x64.zip`.

*(Nếu dùng chế độ **Quét chữ** OCR Local, cài Tesseract theo hướng dẫn ở trên và tải gói ngôn ngữ ngay trong giao diện.)*

---

## Giấy phép

Mã nguồn được phát hành theo [MIT License](LICENSE).

---

## Lưu ý về Display Scaling (Laptop 125% – 150%)

- Nếu màn hình laptop để tỉ lệ **125% – 150%** khiến giao diện bị hẹp hoặc cắt chữ:
  - **Không nên** bật *Override High DPI Scaling* trong Windows Properties vì có thể làm lệch tọa độ chụp (`mss`) và overlay.
  - Cách khắc phục: kéo rộng cửa sổ bảng điều khiển, hoặc tạm đặt **Display Scale của Windows về 100%** khi sử dụng.
---
## 🍜 Tiếp sức cho tác giả

Tool miễn phí, mã nguồn mở. Nếu bạn thấy nó chạy mượt và muốn tiếp thêm kinh phí duy trì (hoặc mua gói mì/ly trà sữa cho tác giả thức đêm fix bug):

- **Bank:** SACOMBANK — `0705113338` — `LUU PHUC THINH`

Không donate cũng không sao cả, bấm cho repo một ⭐ **Star** hoặc báo lỗi ở mục **Issues** là quá quý rồi!
