---
name: windows-environment
description: "OS, shell, and key tool paths for this machine — use when running commands or hardcoding executable paths"
metadata: 
  node_type: memory
  type: user
  originSessionId: 961ec278-6941-4ee9-a9e0-ebf832203b27
---

Windows 11 Pro (build 10.0.26200). Primary shell is PowerShell 5.1; Bash tool uses POSIX shell which does NOT share the Windows PATH.

**Key consequence**: `where ffmpeg`, `ffmpeg --version`, etc. fail in Bash even when ffmpeg is installed, because the Bash tool's PATH differs from the Windows system/user PATH. Always use PowerShell or full absolute paths when running Windows-installed tools.

**ffmpeg**: Installed via WinGet (Gyan.FFmpeg). The machine PATH entry has an embedded newline (WinGet bug), so `where.exe` and Bash both fail to find it. Use absolute path:
`C:\Users\tayya\AppData\Local\Microsoft\WinGet\Packages\Gyan.FFmpeg_Microsoft.Winget.Source_8wekyb3d8bbwe\ffmpeg-8.1.1-full_build\bin\ffmpeg.exe`

**Wolfram**:
- Wolfram Engine 14.3: `C:\Program Files\Wolfram Research\Wolfram Engine\14.3\wolfram.exe`
- WolframScript: `C:\Program Files\Wolfram Research\WolframScript\wolframscript.exe`

**MiKTeX pdflatex**: `C:\Users\tayya\AppData\Local\Programs\MiKTeX\miktex\bin\x64\miktex-pdflatex.exe`
