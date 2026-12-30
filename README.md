<p align="center">
  <img src="assets/banner.png" alt="MangaTrans CTD Banner" width="760">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Python-3.12%2B-3776AB?style=flat-square&logo=python&logoColor=white" alt="Python 3.12+">
  <img src="https://img.shields.io/badge/ONNX-OpenCV%20DNN%20CPU-5C3EE8?style=flat-square&logo=onnx&logoColor=white" alt="ONNX OpenCV DNN CPU">
  <img src="https://img.shields.io/badge/UI-PySide6%20%2B%20QML-41CD52?style=flat-square&logo=qt&logoColor=white" alt="PySide6 + QML">
  <img src="https://img.shields.io/badge/Platform-Windows%20x64-0078D6?style=flat-square&logo=windows&logoColor=white" alt="Windows x64">
  <a href="https://github.com/Yoi-Konoa/MangaTrans-CTD/releases/latest"><img src="https://img.shields.io/github/v/release/Yoi-Konoa/MangaTrans-CTD?style=flat-square&label=download" alt="Latest release"></a>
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
(VIDEO WAS PLAYED AT 1.3x SPEED)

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

## Quick Start (Windows x64 Release)

The pre-built **`v1.0.1`** package is available on [**GitHub Releases**](https://github.com/Yoi-Konoa/MangaTrans-CTD/releases/tag/v1.0.1) — **no Python installation required**.

1. **Download** [`MangaTransCTD-Windows-x64.zip`](https://github.com/Yoi-Konoa/MangaTrans-CTD/releases/download/v1.0.1/MangaTransCTD-Windows-x64.zip) (~291 MiB / ~305 MB). The archive already bundles `MangaTransCTD.exe`, `comic-text-detector.onnx`, `_internal\`, UI locales, and app icons.
2. *(Recommended)* **Verify the SHA-256 checksum** in PowerShell:

   ```powershell
   Get-FileHash .\MangaTransCTD-Windows-x64.zip -Algorithm SHA256
   ```

   **Expected checksum (`v1.0.1`):**

   ```text
   SHA256  MangaTransCTD-Windows-x64.zip
   512a836cda401721460e2058ce5db0176cf1c07fccc318655ce92ad4de786652
   ```

3. **Extract** the entire archive into a dedicated folder, keeping `MangaTransCTD.exe`, `comic-text-detector.onnx`, and the `_internal` folder together at the same level.
4. **Install Visual C++ runtime (if needed):** If Windows reports missing Visual C++ DLLs or the app fails to launch, install [Microsoft Visual C++ Redistributable x64](https://aka.ms/vs/17/release/vc_redist.x64.exe).
5. **Run `MangaTransCTD.exe`**, open **API & Translation**, paste your **Gemini API Key** and/or **Groq API Key** → click **Save settings** → **Test connection**.
6. Switch back to **Workspace**, click **Start** (or press `Alt + Q`) to select your reading area, then press `Alt + W` or **middle-click** to translate.

---

## Upgrading from `v1.0.0` to `v1.0.1`

1. Close any running instance of `MangaTransCTD.exe` (also check the Windows system tray).
2. Extract the `v1.0.1` archive into a **clean folder** (or remove the previous `MangaTransCTD` folder first so files from `v1.0.0` and `v1.0.1` do not mix).
3. **Settings and API keys are kept automatically:**
   - Gemini/Groq API keys remain in Windows Credential Manager (`keyring`).
   - General settings remain in `%LOCALAPPDATA%\MangaTransCTD\config.json`.
4. **UI language default:** On first launch of `v1.0.1`, the interface defaults to **English** (`en`) if `"language"` is not yet saved in `config.json`. Use the language selector in the top bar to switch instantly to **Tiếng Việt**, **日本語**, or **한국어** without restarting.

> Previous release archive and source snapshot remain accessible at tag [`v1.0.0`](https://github.com/Yoi-Konoa/MangaTrans-CTD/releases/tag/v1.0.0) (SHA-256: `f87493f7b8916c4cac4758dbc8146f38ab9ab287a31fcaa295011d54123e2020`).

---

## Run from Source & Build (Developers)

**Requirements:** Windows x64, Python 3.12+ x64, and [Microsoft Visual C++ Redistributable x64](https://aka.ms/vs/17/release/vc_redist.x64.exe).

1. **Clone the repository:**

   ```bash
   git clone https://github.com/Yoi-Konoa/MangaTrans-CTD.git
   cd MangaTrans-CTD
   ```

2. **Download the ONNX model manually:**
   - `comic-text-detector.onnx` (~90 MB) is excluded from git and is **not auto-downloaded** by the app or build script.
   - Download **`comic-text-detector.onnx`** from [mayocream/comic-text-detector-onnx on Hugging Face](https://huggingface.co/mayocream/comic-text-detector-onnx/resolve/main/comic-text-detector.onnx) and place it in the **same directory** as `manga_trans_gui_back.py`.

3. **Install dependencies and run:**

   ```bash
   pip install -r requirements.txt
   python manga_trans_gui_back.py
   ```

   Or double-click **`run_cpu.bat`** (automatically creates `.venv`, installs `requirements.txt`, and launches the app).

4. *(Optional)* **Build a standalone `.exe` (`--noconsole`) and `.zip` on Windows:**
   - Make sure `comic-text-detector.onnx` is present next to `build_cpu.bat` before building.
   - Double-click **`build_cpu.bat`**. Outputs are written to `dist\MangaTransCTD\` (or `..\02_ChayThu\MangaTransCTD\` if that folder exists) and `MangaTransCTD-Windows-x64.zip`.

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

## Changelog

### `v1.0.1`
- **4-language hot-switchable UI:** Added **English** (default), **Tiếng Việt**, **日本語**, and **한국어** (`locales/*.json`, 207 keys each, 100% key parity) with CJK/Hangul font fallbacks.
- **Official app icon:** Embedded multi-resolution `assets/logo.ico` into `MangaTransCTD.exe`, the main window, Windows taskbar (`AppUserModelID`), and system tray.
- **Smart site/window locking:** Auto-whitelists the active reading site from the browser title (with HWND fallback and customizable `blocked_tabs`) and clears stale overlays immediately on chapter/title changes.
- **Vertical manga pipeline & Unicode path fixes:** Switched OpenCV ONNX loading to an in-memory buffer for non-ASCII paths, tightened furigana filtering, capped vertical bubble grouping thresholds, and clamped overlay boxes inside viewport bounds.
- **Logging stability under `--noconsole`:** Fixed `QTextCursor.MoveOperation.End` for PySide6 6.12+ and guaranteed UTF-8 log output to both the **Logs** tab and `%LOCALAPPDATA%\MangaTransCTD\runtime.log`.

---

## Known Issues & Limitations

- **Windows x64 only:** Relies on Win32 hooks (`WH_MOUSE_LL`), `ctypes.windll`, and Windows Credential Manager (`WinVaultKeyring`); Linux and macOS are not supported.
- **Display Scaling (125%–150% laptops):** If Windows scaling at **125%–150%** cramps the UI or clips labels, **avoid** enabling *Override High DPI Scaling* in Windows Properties, as it can throw off `mss` capture coordinates and overlay alignment. Workaround: widen the control window, or temporarily set **Windows Display Scale to 100%** while reading.
- **Manual ONNX model download for source/build:** `comic-text-detector.onnx` is bundled inside pre-built Release `.zip` archives, but developers running from source or running `build_cpu.bat` must download it manually first (`CTD_MODEL_URL` is currently a reference constant only).
- **Build & CI:** `build_cpu.bat` only runs locally on Windows; automated test suites and GitHub Actions release workflows are not yet configured.
- **Provider model availability:** Gemini/Groq model IDs configured in `manga_trans_gui_back.py` depend on upstream API availability — use **API & Translation → Test connection** to verify your keys and active models.

---

## License

Released under the [MIT License](LICENSE). Third-party libraries (PySide6, OpenCV, etc.) and the ONNX model remain subject to their respective licenses.

---

## Support the Project

This tool is free and open source. If it saves you time and you want to chip in toward maintenance:

- **Bank:** SACOMBANK — `0705113338` — `LUU PHUC THINH`

No donation is expected — a ⭐ **Star** on the repo or a bug report in **Issues** already goes a long way.
