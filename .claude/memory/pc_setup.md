---
name: pc-setup
description: "Full PC setup requirements — tools, versions, install methods, and known quirks. Read this when setting up on a new machine."
metadata: 
  node_type: memory
  type: reference
  originSessionId: 961ec278-6941-4ee9-a9e0-ebf832203b27
---

# PC Setup Requirements for TayyabMainWork

OS target: **Windows 11 Pro**. All tools below are required for the LaTeX + Wolfram Language + video workflow in this project.

---

## 1. MiKTeX (LaTeX)

- **Version**: 26.5 (user install, not system-wide)
- **Install**: Download from https://miktex.org/download — choose the per-user installer
- **Install path**: `C:\Users\<user>\AppData\Local\Programs\MiKTeX`
- **Key binary**: `...\miktex\bin\x64\miktex-pdflatex.exe`
- **After install**: Run `miktex packages check-update` once from terminal to clear the update-nag warning. Also clear `%APPDATA%\MiKTeX\miktex\config\issues.json` (set it to `[]`) if the nag persists.
- **VS Code**: Install the **LaTeX Workshop** extension. Add to `settings.json`:
  ```json
  "latex-workshop.chktex.enabled": false,
  "latex-workshop.latex.autoBuild.run": "onSave",
  "latex-workshop.view.pdf.viewer": "tab",
  "latex-workshop.latex.tools": [
    {
      "name": "pdflatex",
      "command": "C:/Users/<user>/AppData/Local/Programs/MiKTeX/miktex/bin/x64/miktex-pdflatex.exe",
      "args": ["--enable-installer", "-synctex=1", "-interaction=nonstopmode", "-file-line-error", "%DOC%"],
      "env": {}
    }
  ],
  "latex-workshop.latex.recipes": [
    { "name": "pdflatex × 2", "tools": ["pdflatex", "pdflatex"] }
  ]
  ```

---

## 2. Wolfram / Mathematica

### Wolfram Engine 14.3
- **Purpose**: Modern kernel for running `.wl` scripts
- **Install path**: `C:\Program Files\Wolfram Research\Wolfram Engine\14.3`
- **Key binary**: `...\wolfram.exe`
- **Free for developers**: https://www.wolfram.com/engine/

### WolframScript
- **Purpose**: CLI runner for `.wl` files (`wolframscript -file foo.wl`)
- **Install**: Comes bundled with Wolfram Engine, or download standalone from Wolfram
- **Install path**: `C:\Program Files\Wolfram Research\WolframScript`
- **Key binary**: `...\wolframscript.exe`
- **This is the primary way `.wl` scripts are run in this project**

---

## 3. ffmpeg

- **Version**: 8.1.1-full_build (Gyan build)
- **Install method**: WinGet — `winget install Gyan.FFmpeg`
- **Install path**: `C:\Users\<user>\AppData\Local\Microsoft\WinGet\Packages\Gyan.FFmpeg_Microsoft.Winget.Source_8wekyb3d8bbwe\ffmpeg-8.1.1-full_build\bin\ffmpeg.exe`
- **Known WinGet bug**: The PATH entry added by WinGet contains an embedded newline, so `where.exe ffmpeg` and the Bash shell both fail to find it even after install. Workarounds:
  1. **Hardcode the full path** in any script that calls ffmpeg (done in `teaser1.wl`)
  2. **Fix manually**: Open *System → Advanced → Environment Variables*, find the ffmpeg entry under System variables, delete it, and re-add it as a single unbroken line
- **Used by**: `teaser1.wl` for encoding PNG frames into MP4

---

## 4. Pandoc (LaTeX → DOCX)

- **Install method**: WinGet — `winget install JohnMacFarlane.Pandoc`
- **Install path**: `C:\Users\<user>\AppData\Local\Pandoc\pandoc.exe` or `C:\Program Files\Pandoc\pandoc.exe`
- **Used by**: `/givedoc` command to convert `.tex` files to `.docx`
- **Note**: Conversion is best-effort — complex LaTeX packages and custom macros may not render perfectly in DOCX.

---

## 5. VS Code extensions

- **LaTeX Workshop** — LaTeX editing, PDF preview, auto-build
- **Claude Code** — AI assistant (this tool)

---

## Quirks to remember on new PC

- **Bash tool PATH ≠ Windows PATH**: The Claude Code Bash tool runs in a POSIX shell that does not inherit the Windows system/user PATH. Always use PowerShell for Windows-installed tools, or hardcode absolute paths.
- **MiKTeX update nag**: Clear `%APPDATA%\MiKTeX\miktex\config\issues.json` → set to `[]` after running the update check.
- **chktex disabled**: `latex-workshop.chktex.enabled: false` is set in VS Code — chktex is not used in this project.
- **ffmpeg path**: Must be absolute in `.wl` scripts due to the WinGet PATH newline bug above.

---

**Why:** User is migrating to a new PC and needs Claude to remember the full toolchain so setup can be reproduced exactly.
**How to apply:** When the user mentions a new machine or setup, refer to this file and guide them through installing each tool in the order listed.
