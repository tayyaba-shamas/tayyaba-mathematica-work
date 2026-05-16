Compile a LaTeX file into a PDF. Work iteratively until the PDF is generated with exit code 0 and no errors.

## Step-by-step process

1. **Check argument**: If `$ARGUMENTS` is empty or blank, output exactly `file needed` and stop immediately — do not proceed.

2. **Identify the target file**: Use `$ARGUMENTS` as the file path. If it is not absolute, resolve it relative to the current working directory. Verify the file exists; if not, output `file not found: $ARGUMENTS` and stop. Resolve the absolute path.

3. **First compile pass**: Run pdflatex with full error reporting:
   ```
   "C:/Users/tayya/AppData/Local/Programs/MiKTeX/miktex/bin/x64/miktex-pdflatex.exe" -interaction=nonstopmode -file-line-error <file>.tex
   ```
   Capture stdout+stderr. Report progress to the user: which page numbers are being typeset (the `[N]` markers in pdflatex output show page progress).

4. **Parse the output for problems** in this priority order:
   - **Fatal errors** (lines starting with `!` or containing `LaTeX Error:`): these must be fixed before the PDF can exist.
   - **Overfull/Underfull \hbox or \vbox**: note these but treat as non-blocking unless severe (>20pt).
   - **Missing file errors** (`File '...' not found`): report to user — cannot auto-fix.
   - **MiKTeX update nag** (`major issue: So far, you have not checked for MiKTeX updates`): ignore entirely — not a real error.

5. **For each fatal error, diagnose and fix**:
   - `Unknown option 'X' for package Y` → remove or replace the invalid option in the `\usepackage` line.
   - `Undefined control sequence \foo` → check if a package providing `\foo` is missing from the preamble, or if there's a typo; fix the source.
   - `Environment X undefined` → add the required package or fix the environment name.
   - `Illegal unit of measure` → a bare number is being used where a dimension is needed; add a unit (e.g. `pt`) or restructure the macro that caused it.
   - `File ended while scanning` / `Runaway argument` → find the unclosed brace/environment and close it.
   - `Missing $ inserted` → wrap the offending token in `$...$`.
   - `\begin{X} ended by \end{Y}` → fix the mismatched environment.
   - General: read the line number from the error, read that line and surrounding context from the .tex file, understand the issue, and edit the file to fix it.

6. **After each fix**, re-run pdflatex and repeat from step 3. Show the user a one-line summary of what was fixed and the new error count.

7. **Overfull \hbox fixes** (only attempt if no fatal errors remain):
   - Caused by `\colorbox{\makebox[\linewidth]...}` → subtract `2\fboxsep` from the makebox width using `\dimexpr\linewidth-2\fboxsep\relax`.
   - Caused by a long word or URL → add `\-` hyphenation hints or wrap in `\sloppy`.
   - Caused by math → usually harmless; leave unless very large.

8. **Second compile pass** (for cross-references and labels): run pdflatex a second time after the first clean pass. Check for `Label(s) may have changed` warnings — if present, run a third pass.

9. **Report completion**: State the output filename, page count, and file size from the `Output written on ...` line. Example: `PDF generated: basic.pdf (11 pages, 132750 bytes)`.

## Rules
- Never use `--no-error-on-failure` or other flags that hide errors.
- Never stop after a single failed attempt — keep fixing and recompiling.
- Do not modify content or wording of the document; only fix LaTeX syntax/package errors.
- If an error cannot be auto-fixed (e.g. missing asset file), clearly explain what the user needs to provide and stop.
- The MiKTeX update nag is not an error — ignore it in all output and do not mention it to the user.
