Run a Wolfram Language script file using wolframscript.

## Steps

1. **Check argument**: If `$ARGUMENTS` is empty or blank, output exactly `file needed` and stop immediately — do not proceed.

2. **Resolve the file path**: Use `$ARGUMENTS` as the file path. If it is not absolute, resolve it relative to the current working directory (`c:\TayyabMainWork`). Verify the file exists; if not, output `file not found: $ARGUMENTS` and stop.

3. **Run the script** using Bash:
   ```
   "C:/Program Files/Wolfram Research/WolframScript/wolframscript.exe" -file "$ARGUMENTS"
   ```
   Stream all output to the user as it arrives.

4. **Report result**: When the process exits, state the exit code. If non-zero, flag it as an error.

## Rules
- Never edit or modify the `.wl` file before running it.
- Do not retry on failure — report the error and stop.
