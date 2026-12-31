<p align="center">
  <img src="assets/banner.png" alt="MangaTrans CTD Banner" width="760">
</p>

<p align="center">
  <a href="https://github.com/Yoi-Konoa/MangaTrans-CTD/releases/latest"><img src="https://img.shields.io/github/v/release/Yoi-Konoa/MangaTrans-CTD?style=flat-square&label=download" alt="Latest release"></a>
  <img src="https://img.shields.io/badge/Platform-Windows%20x64-0078D6?style=flat-square&logo=windows&logoColor=white" alt="Windows x64">
  <img src="https://img.shields.io/badge/Lightweight-CPU%20Friendly-2EA44F?style=flat-square" alt="Lightweight CPU Friendly">
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-MIT-yellow.svg?style=flat-square" alt="License: MIT"></a>
</p>

<h1 align="center">
  <img src="assets/logo.png" alt="MangaTrans CTD Logo" width="44" align="absmiddle">
  MangaTrans CTD (v1.0.1)
</h1>

<p align="center">
  <strong>Read raw manga, comics, or visual novels anywhere on your Windows screen.</strong><br>
  Press <code>Alt + Q</code>, highlight the page, and read instant translations right over the speech bubbles.<br>
  No GPU required · No 5–6 GB AI models · No Python setup · Free &amp; Open Source
</p>

---

## Demo

https://github.com/user-attachments/assets/1a9fc9b0-58dc-4ecb-a28d-aef2b9d70586

*(Video played at 1.3x speed)*

---

## Why MangaTrans CTD?

- **Works everywhere on Windows, not just browsers:** Read raw manga on websites, PDFs, local image viewers, or even Japanese visual novels and games — if it's on your screen, you can translate it.
- **Lightweight & laptop-friendly:** Runs bubble detection offline on your CPU (~291 MB total download). No dedicated GPU, no 32 GB RAM, and no 25 GB of disk space required.
- **Fast, natural translations with zero subscription:** Bring your own free **Gemini** or **Groq** API key. Built-in auto-fallback switches providers if one hits a rate limit, so your reading doesn't get interrupted.
- **Built for vertical Japanese manga:** Filters out tiny furigana, keeps tall narrow bubbles intact, and reads dialogue in the right order (`auto`, `rtl`, `ltr`).
- **Comfortable one-handed reading:** Click the **middle mouse button** to translate right away without messing up your browser tabs.
- **Stays out of your way:** Automatically locks onto the reading site/window you select (`Alt + Q`), hides the overlay when you switch tabs, and clears old translations when you move to the next chapter.
- **Your language, your style:** Switch the app UI instantly between **English**, **Tiếng Việt**, **日本語**, and **한국어** without restarting. Supports 24 source/target languages, 7 translation styles, and 14 color themes.
- **4 modes for every need:**
  - *Smart Reader* — Live translation overlay directly on speech bubbles
  - *Text Scan* — 100% offline local OCR via Tesseract (zero API quota used)
  - *Quick Scan* — Translate a quick snippet into the Results tab
  - *Full Screen* — Capture and translate your entire primary screen

---

## Quick Start (No Coding Required)

Download the pre-built **`v1.0.1`** release for Windows x64 — **unzip and run, no Python installation needed**.

1. **Download** [`MangaTransCTD-Windows-x64.zip`](https://github.com/Yoi-Konoa/MangaTrans-CTD/releases/download/v1.0.1/MangaTransCTD-Windows-x64.zip) (~291 MiB / ~305 MB).
2. **Extract the entire ZIP** into its own folder (keep `MangaTransCTD.exe`, `comic-text-detector.onnx`, and `_internal\` together).
3. **Run `MangaTransCTD.exe`.**
   - *Note:* Because the app is not code-signed yet, Windows may show **"Windows protected your PC"**. Click **More info → Run anyway**.
   - *If Windows reports a missing DLL:* Install [Microsoft Visual C++ Redistributable x64](https://aka.ms/vs/17/release/vc_redist.x64.exe).
4. **Add a free API key:** Open **API & Translation**, paste your **Gemini** and/or **Groq** API key → click **Save settings** → **Test connection**.
5. **Start reading:** Go back to **Workspace**, click **Start** (or press `Alt + Q`) to select your reading area, then press `Alt + W` or **middle-click** to translate.

<details>
<summary><b>Verify SHA-256 Checksum (optional)</b></summary>

```powershell
Get-FileHash .\MangaTransCTD-Windows-x64.zip -Algorithm SHA256
```

**Expected checksum (`v1.0.1`):**
```text
512a836cda401721460e2058ce5db0176cf1c07fccc318655ce92ad4de786652
```
</details>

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

## Privacy & API Key Storage

- **API keys are encrypted by Windows:** Stored securely in **Windows Credential Manager** via `keyring` (`WinVaultKeyring`), never as plaintext in `config.json`.
- **Local settings & logs:** Stored in `%LOCALAPPDATA%\MangaTransCTD\config.json` and `runtime.log` (with API keys automatically redacted as `[REDACTED]`).
- **Offline option:** Dialogue crops are only sent to Gemini/Groq during cloud translation modes. *Text Scan (Local OCR)* stays completely on your PC.

---

## Upgrading from `v1.0.0` to `v1.0.1`

1. Close any running instance of `MangaTransCTD.exe` (check the system tray).
2. Extract `v1.0.1` into a **clean folder** so old and new files do not mix.
3. **Your settings and API keys are kept automatically** in Windows Credential Manager and `%LOCALAPPDATA%\MangaTransCTD\config.json`.
4. The UI defaults to **English** (`en`) if `"language"` is not saved yet — switch anytime from the top bar.

> Previous release remains available at [`v1.0.0`](https://github.com/Yoi-Konoa/MangaTrans-CTD/releases/tag/v1.0.0) (SHA-256: `f87493f7b8916c4cac4758dbc8146f38ab9ab287a31fcaa295011d54123e2020`).

---

## Optional: Local OCR (Tesseract)

Only needed if you want completely offline *Text Scan* (not required for Gemini/Groq translation):
1. In **Workspace**, select **Text Scan (Local OCR)**.
2. Click **Install Tesseract OCR** to open the [Windows Tesseract download page](https://github.com/UB-Mannheim/tesseract/wiki).
3. Choose your source language and click **Download OCR pack for source language** (or **Download JA · VI · EN bundle**).

---

## For Developers (Run from Source & Build)

**Requirements:** Windows x64, Python 3.12+ x64, and [Microsoft Visual C++ Redistributable x64](https://aka.ms/vs/17/release/vc_redist.x64.exe).

1. **Clone the repository:**
   ```bash
   git clone [https://github.com/Yoi-Konoa/MangaTrans-CTD.git](https://github.com/Yoi-Konoa/MangaTrans-CTD.git)
   cd MangaTrans-CTD
   ```
2. **Download the ONNX model:** Grab **`comic-text-detector.onnx`** (~90 MB) from [mayocream/comic-text-detector-onnx on Hugging Face](https://huggingface.co/mayocream/comic-text-detector-onnx/resolve/main/comic-text-detector.onnx) and place it next to `manga_trans_gui_back.py`.
3. **Run:** Install with `pip install -r requirements.txt` and run `python manga_trans_gui_back.py` (or just double-click **`run_cpu.bat`**).
4. **Build `.exe` / `.zip`:** With `comic-text-detector.onnx` next to `build_cpu.bat`, double-click **`build_cpu.bat`**.

**Tech stack:** Python 3.12+ · OpenCV DNN CPU (`comic-text-detector.onnx`) · PySide6 + QML · Win32 `WH_MOUSE_LL` & `keyring`.

---

## Known Issues & Limitations

- **Windows x64 only** (relies on Win32 hooks and Windows Credential Manager).
- **Display Scaling (125%–150% laptops):** Avoid enabling *Override High DPI Scaling* in Windows Properties, as it can throw off capture coordinates and overlay alignment. Workaround: widen the control window, or temporarily set Windows Display Scale to 100% while reading.
- **Provider model availability:** Gemini/Groq model IDs depend on upstream API availability — use **API & Translation → Test connection** to verify your active setup.

---

## Changelog

### `v1.0.1`
- **4-language hot-switchable UI:** Added **English** (default), **Tiếng Việt**, **日本語**, and **한국어** (`locales/*.json`, 207 keys each, 100% key parity) with CJK/Hangul font fallbacks.
- **Official app icon:** Embedded multi-resolution `assets/logo.ico` into `MangaTransCTD.exe`, the main window, Windows taskbar (`AppUserModelID`), and system tray.
- **Smart site/window locking:** Auto-whitelists the active reading site from the browser title (with HWND fallback and customizable `blocked_tabs`) and clears stale overlays immediately on chapter/title changes.
- **Vertical manga pipeline & Unicode path fixes:** Switched OpenCV ONNX loading to an in-memory buffer for non-ASCII paths, tightened furigana filtering, capped vertical bubble grouping thresholds, and clamped overlay boxes inside viewport bounds.
- **Logging stability under `--noconsole`:** Fixed `QTextCursor.MoveOperation.End` for PySide6 6.12+ and guaranteed UTF-8 log output to both the **Logs** tab and `%LOCALAPPDATA%\MangaTransCTD\runtime.log`.

---

## License

Released under the [MIT License](LICENSE). Third-party libraries (PySide6, OpenCV, etc.) and the ONNX model remain subject to their respective licenses.

---

## Support the Project

This tool is free and open source. If it saves you time and you want to chip in toward maintenance (Vietnam only):

<img width="289" height="305" alt="image" src="https://github.com/user-attachments/assets/19b974e2-adfc-4a94-8afa-cdbc09619605" />

No donation is expected — a ⭐ **Star** on the repo or a bug report in **Issues** already goes a long way.
