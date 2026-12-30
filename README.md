<p align="center">
  <img src="assets/banner.png" alt="MangaTrans CTD Banner" width="760">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Python-3.12%2B-3776AB?style=flat-square&logo=python&logoColor=white" alt="Python 3.12+">
  <img src="https://img.shields.io/badge/ONNX-OpenCV%20DNN%20CPU-5C3EE8?style=flat-square&logo=onnx&logoColor=white" alt="ONNX OpenCV DNN CPU">
  <img src="https://img.shields.io/badge/UI-PySide6%20%2B%20QML-41CD52?style=flat-square&logo=qt&logoColor=white" alt="PySide6 + QML">
  <img src="https://img.shields.io/badge/Platform-Windows%20x64-0078D6?style=flat-square&logo=windows&logoColor=white" alt="Windows x64">
  <a href="../../releases/latest"><img src="https://img.shields.io/github/v/release/Yoi-Konoa/MangaTrans-CTD?style=flat-square&label=download" alt="Latest release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-yellow.svg?style=flat-square" alt="License: MIT"></a>
</p>

<h1 align="center">
  <img src="assets/logo.png" alt="MangaTrans CTD Logo" width="44" align="absmiddle">
  MangaTrans CTD (v1.0.1)
</h1>

<p align="center">
  Real-time on-screen overlay manga/comic translator for Windows.<br>
  Offline <strong>Comic Text Detector</strong> (ONNX CPU) · <strong>PySide6 + QML</strong> (4-language UI) · <strong>Gemini / Groq API</strong> · Optional local OCR (<strong>Tesseract</strong>)
</p>

---

## Demo

<p align="center">
  <video src="assets/demo.mp4" controls muted loop width="720"></video>
</p>

<p align="center">
  <a href="assets/demo.mp4">▶ Watch 13s Demo Video (<code>assets/demo.mp4</code>)</a>
</p>

---

## Key Features

- **Offline speech-bubble detection (CPU):** Runs `comic-text-detector.onnx` through OpenCV DNN CPU, supporting Unicode/non-ASCII paths without a dedicated GPU.
- **Furigana filtering & vertical bubble grouping:** Tuned for vertical Japanese text, keeping narrow vertical bubbles intact and clustering dialogue by reading order (`auto`, `rtl`, `ltr`).
- **Parallel Gemini & Groq API support:** Measures latency, surfaces clear error notices, and falls back automatically when one provider is throttled or fails.
- **One-handed reading mode (middle click):** Uses a Windows hook (`WH_MOUSE_LL`) to temporarily intercept middle clicks inside the reader window (leaving the tab strip clear), with a toggle in the **Workspace** view.
- **Smart site/window locking (auto whitelist):** Extracts the site name from the browser title on region selection (`Alt + Q`) to stay active across chapters/pages, hides the overlay and restores middle click when switching tabs/windows, and clears stale boxes on title changes (with HWND fallback and customizable `blocked_tabs` in `config.json`).
- **Four operating modes:**
  - *Smart Reader* (live overlay on dialogue boxes)
  - *Text Scan* (local Tesseract OCR, zero API quota)
  - *Quick Scan* (translate selection into the Results tab)
  - *Full Screen* (primary display capture)
- **Hot-switchable 4-language UI (`v1.0.1`):** Switch the interface between **English** (default), **Tiếng Việt**, **日本語**, and **한국어** without restarting — stored under `"language"` in `config.json` and kept separate from OCR/translation languages. Includes 24 source/target languages, 7 translation styles, and 14 color themes (with an optional Christmas snow effect).
- **Live logs & session stats:** Timestamped **Logs** tab plus UTF-8 file logging at `%LOCALAPPDATA%\MangaTransCTD\runtime.log` (safe under `--noconsole`, redacting API keys as `[REDACTED]`).

---

## Config Storage & API Key Security

- **API keys (Gemini / Groq):** Stored in **Windows Credential Manager** via `keyring` (`WinVaultKeyring`), **not** as plaintext in `config.json`.
- **General settings (UI `"language"`, translation languages, theme, font size, middle-click mode, etc.):** `%LOCALAPPDATA%\MangaTransCTD\config.json`
- **Log file:** `%LOCALAPPDATA%\MangaTransCTD\runtime.log`
- **Local OCR packs (if using Tesseract):** `%LOCALAPPDATA%\MangaTransCTD\tessdata`

> Dialogue crops are only sent to API providers during cloud translation modes. *Text Scan (Local OCR)* stays completely on-device.

---

## Quick Start (Run from Source)

> **Note:** Pre-built `.exe` packages for `v1.0.1` will be uploaded to the **Releases** section later. For now, please run directly from source using the steps below.

**Requirements:** Windows x64, Python 3.12+ x64, and [Microsoft Visual C++ Redistributable x64](https://aka.ms/vs/17/release/vc_redist.x64.exe).

1. **Clone the repository:**

   ```bash
   git clone https://github.com/Yoi-Konoa/MangaTrans-CTD.git
   cd MangaTrans-CTD
   ```

2. **Download the ONNX model (excluded from git due to size ~90 MB):**
   - Download **`comic-text-detector.onnx`** from [mayocream/comic-text-detector-onnx on Hugging Face](https://huggingface.co/mayocream/comic-text-detector-onnx/resolve/main/comic-text-detector.onnx).
   - Place `comic-text-detector.onnx` in the **same directory** as `manga_trans_gui_back.py`.

3. **Install dependencies and run:**

   ```bash
   pip install -r requirements.txt
   python manga_trans_gui_back.py
   ```

   Or simply double-click **`run_cpu.bat`** (automatically creates `.venv`, installs `requirements.txt`, and launches the app).

4. **Configure API keys & start reading:**
   - Open **API & Translation**, paste your **Gemini API Key** and/or **Groq API Key**, then click **Save settings** and **Test connection**.
   - Return to **Workspace**, click **Start** (or press `Alt + Q`) to select the reading area, then press `Alt + W` or **middle-click** to translate.

5. *(Optional)* **Build a standalone `.exe` (`--noconsole`) and `.zip`:**
   - Double-click **`build_cpu.bat`**. Outputs are written to `dist\MangaTransCTD\` and `MangaTransCTD-Windows-x64.zip`.

---

## Optional: Local OCR (Tesseract)

**Tesseract OCR is optional:** only install it if you want on-device *Text Scan*. It is not required for offline bubble detection or Gemini/Groq translation, and it is **not bundled** with the app:

1. Open the app, go to **Workspace**, and select **Text Scan (Local OCR)**.
2. Click **Install Tesseract OCR** to open the [Windows Tesseract download page](https://github.com/UB-Mannheim/tesseract/wiki), then install it.
3. Choose your source language in the app and click **Download OCR pack for source language** (or **Download JA · VI · EN bundle**).

---

## Shortcuts

| Shortcut | Action |
| :--- | :--- |
| `Alt + Q` | Select screen region to translate |
| `Alt + W` / Middle Click | Capture and translate immediately |
| `Alt + S` | Pause / Resume (restores default middle click) |
| `Alt + H` | Show / Hide overlay text |
| `Alt + Esc` | Quit the application completely |

---

## Display Scaling Notes (125%–150% Laptops)

- If Windows scaling at **125%–150%** cramps the UI or clips labels:
  - **Avoid** enabling *Override High DPI Scaling* in Windows Properties, as it can throw off `mss` capture coordinates and overlay alignment.
  - Workaround: widen the control window, or temporarily set **Windows Display Scale to 100%** while reading.

---

## License

Released under the [MIT License](LICENSE). Third-party libraries (PySide6, OpenCV, etc.) and the ONNX model remain subject to their respective licenses.

---

## Support the Project

This tool is free and open source. If it saves you time and you want to chip in toward maintenance:

- **Bank:** SACOMBANK — `0705113338` — `LUU PHUC THINH`

No donation is expected — a ⭐ **Star** on the repo or a bug report in **Issues** already goes a long way.
