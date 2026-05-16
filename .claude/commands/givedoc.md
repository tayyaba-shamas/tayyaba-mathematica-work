Convert a LaTeX file to a DOCX file using Pandoc.

## Steps

1. **Check argument**: If `$ARGUMENTS` is empty or blank, output exactly `file needed` and stop immediately — do not proceed.

2. **Resolve the file path**: Use `$ARGUMENTS` as the file path. If it is not absolute, resolve it relative to the current working directory. Verify the file exists; if not, output `file not found: $ARGUMENTS` and stop.

3. **Find Pandoc**: Try in this order using PowerShell:
   - Known path (fastest): `C:\Users\tayya\AppData\Local\Pandoc\pandoc.exe`
   - `(Get-Command pandoc -ErrorAction SilentlyContinue).Source`
   - `$env:LOCALAPPDATA\Pandoc\pandoc.exe`
   - `C:\Program Files\Pandoc\pandoc.exe`
   - WinGet path: `$env:LOCALAPPDATA\Microsoft\WinGet\Packages\JohnMacFarlane.Pandoc_*\pandoc.exe`

   If not found, output: `pandoc not installed — run: winget install JohnMacFarlane.Pandoc` and stop.

4. **Determine output path**: Same directory and base name as the input file, with `.docx` extension.

5. **Detect fonts from the LaTeX preamble**: Scan the `.tex` file for font package hints and map them to Word-compatible font names:
   - `mathptmx` or `times` → `Times New Roman`
   - `helvet` → `Arial`
   - `palatino` or `mathpazo` → `Palatino Linotype`
   - `lmodern` or no font package → `Calibri` (Word default)
   - `libertine` → `Linux Libertine O`

   Set `$mainFont` to the detected body font and `$sansFont` to the detected sans font (default `Arial` if helvet present, else `Calibri`).

6. **Check for a reference DOCX**: Look for a file named `reference.docx` in the same directory as the input file, then in `c:\TayyabMainWork\`. If found, use `--reference-doc="<path>"` in the pandoc call — this is the most reliable way to carry over fonts and styles.

7. **Run Pandoc** using PowerShell:

   If a reference doc was found:
   ```
   & "<pandoc>" "$ARGUMENTS" -o "<output>.docx" --from=latex --to=docx `
       --reference-doc="<reference.docx>" `
       --standalone
   ```

   Otherwise, pass detected fonts as variables:
   ```
   & "<pandoc>" "$ARGUMENTS" -o "<output>.docx" --from=latex --to=docx `
       --variable "mainfont=<mainFont>" `
       --variable "sansfont=<sansFont>" `
       --variable "monofont=Courier New" `
       --standalone
   ```

   Capture stdout and stderr.

8. **Report result**: On success output the output filename, file size, fonts used, and whether a reference doc was applied. On failure, print the pandoc error output and flag it.

## Rules
- Never edit or modify the `.tex` file.
- Do not retry on failure — report the error and stop.
- Pandoc conversion of LaTeX is best-effort; complex packages (`tcolorbox`, `titlesec`, custom colour boxes) will not fully render in DOCX — text and structure are preserved but not all visual styling.
- Font variables (`--variable mainfont`) affect DOCX output only when the output engine supports them; a proper `reference.docx` template is always more reliable for full font fidelity.
