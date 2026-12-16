---
summary: Reference workflow for offline-safe HTML/CSS/SVG-to-PNG rendering via headless Chrome on Windows and lossless .docx embedded media extraction
tags:
  - knowledge
  - tools
  - design
  - windows
updated: 2026-12-15
---

# Windows Visual Assets (HTML-to-PNG & DOCX Media Extraction)

Reference design runbook for generating pixel-exact banners, badges, and UI mockups or extracting embedded maps/figures from Word documents on Windows without quality loss.

## 1. Offline-Safe HTML/CSS/SVG to PNG via Headless Chrome

1. **Avoid CDN fonts in sandbox:** External `fonts.googleapis.com` links fail in no-network sandboxes. Download variable `.ttf` fonts once via PowerShell with TLS 1.2 (`[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::Tls12`) using `BypassSandbox: true`, verify TrueType header bytes (`00 01 00 00`), and load via local `@font-face`.
2. **Sandbox-safe Chrome invocation:** Direct `chrome.exe --headless=new --screenshot=...` fails silently in the Windows sandbox without a writable user data directory. Always pass `--no-sandbox`, `--allow-file-access-from-files`, and `--user-data-dir="<writable-temp-dir>"` via `Start-Process -Wait`:

   ```powershell
   Start-Process -FilePath "C:\Program Files\Google\Chrome\Application\chrome.exe" -ArgumentList @(
     "--headless=new", "--no-sandbox", "--disable-gpu", "--hide-scrollbars",
     "--allow-file-access-from-files", "--user-data-dir=`"$tmpProfile`"",
     "--force-device-scale-factor=2", "--window-size=1584,396",
     "--screenshot=`"$outPng`"", "`"$fileUri`""
   ) -Wait -PassThru -NoNewWindow
   ```

3. **Verify & Inspect Output:**
   - Check exact pixel dimensions (`1584×396` for 1x, `3168×792` for 2x Retina) via `[System.Drawing.Image]::FromFile($outPng)`.
   - Remove the temporary `.chrome-tmp` directory afterward.
   - Visually inspect the rendered PNG with `read_file` to catch gradient banding/seams, font fallback, grain balance, or card clipping before finalizing.

## 2. Lossless Image Extraction from `.docx`

Never screenshot document pages when original embedded media exists inside the `.docx` archive:

1. Open the `.docx` archive with `[System.IO.Compression.ZipFile]::OpenRead($docxPath)` and inspect `word/media/*`.
2. Extract the native entry directly with `ZipFileExtensions::ExtractToFile` to preserve exact original bytes and DPI; only convert format (`System.Drawing.Image`) when a companion PNG/JPG is needed.
3. Verify dimensions/DPI and inspect the extracted image with `read_file`. Note the native embedded pixel cap if a print-grade (300 DPI) export from the original GIS/design source is still needed.
