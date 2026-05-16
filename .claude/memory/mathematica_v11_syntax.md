---
name: wolfram-14-setup
description: "Wolfram 14 installation and PowerShell usage — WL script execution, command-line syntax, and integration"
metadata: 
  node_type: memory
  type: reference
  originSessionId: 44c51a3c-b220-42ed-a20f-6c7d1ac469b4
---

# Wolfram 14 — Installation & PowerShell Usage

The user has **Wolfram 14.3** engine installed at:
`C:\Program Files\Wolfram Research\Wolfram Engine\14.3\`

## Running Wolfram Scripts in PowerShell

### Method 1: Direct Script Execution
```powershell
wolframscript -file "path\to\script.wl"
```

### Method 2: Inline Code
```powershell
wolframscript -code 'Print["Hello from Wolfram 14"]'
```

### Method 3: Interactive Mode
```powershell
wolframscript
```
This launches the REPL where you can execute Wolfram Language commands interactively.

### Method 4: Using Call Operator (if path contains spaces)
```powershell
& "C:\Program Files\Wolfram Research\Wolfram 14\wolframscript.exe" -file "C:\path\to\script.wl"
```

## Common PowerShell + Wolfram Patterns

### Capture Output in Variable
```powershell
$output = & wolframscript -code 'Prime[1000]'
Write-Output $output
```

### Pass Arguments to Script
```powershell
wolframscript -script "script.wl" arg1 arg2 arg3
```
Access via `$ScriptCommandLine` in the WL script:
```mathematica
args = Rest[$ScriptCommandLine];
Print[args]
```

### Run with Specific Kernel
```powershell
wolframscript -kernel "C:\path\to\WolframKernel.exe" -file "script.wl"
```

### Suppress Output / Run Silent
```powershell
wolframscript -code 'Do[expr, {i, 1000}]' | Out-Null
```

---

## Named Characters — INVALID in v11 (will produce `Syntax::sntufn`)

Do NOT use these — they do not exist in WL 11:

| Invalid | Use instead |
|---|---|
| `\[OverBar]` | Use `"-"` as overscript string (see below) |
| `\[Gt]` | Use plain `>` character in strings |
| `\[LtEqual]` | Use `\[LessEqual]` (≤) |
| `\[Squared]` | Use `\!\(\*SuperscriptBox[\(2\), \(\)]\)` or just write `2` |

## Named Characters — VALID in v11

These are confirmed to work:
`\[Alpha]`, `\[Beta]`, `\[Gamma]`, `\[Pi]`, `\[Sigma]`, `\[Tau]`, `\[Mu]`,
`\[Psi]`, `\[Phi]`, `\[Eta]`, `\[Chi]`, `\[Upsilon]`, `\[CapitalUpsilon]`,
`\[CapitalGamma]`, `\[CapitalLambda]`, `\[CapitalPi]`, `\[CapitalSigma]`,
`\[LongDash]`, `\[Dash]`, `\[Rule]`, `\[TildeEqual]`, `\[ThinSpace]`,
`\[LessEqual]`, `\[GreaterEqual]`, `\[PlusMinus]`, `\[Ellipsis]`,
`\[FilledSmallSquare]`, `\[Bullet]`, `\[Times]`, `\[Minus]`,
`\[ScriptB]`, `\[ScriptL]`, `\[ScriptCapitalO]`, `\[ScriptCapitalE]`,
`\[LeftAngleBracket]`, `\[RightAngleBracket]`, `\[LeftDoubleBracket]`, `\[RightDoubleBracket]`,
`\[OpenCurlyDoubleQuote]`, `\[CloseCurlyDoubleQuote]`,
`\[LongEqual]`, `\[Proportional]`, `\[Infinity]`,
`\[ODoubleDot]` (ö), `\[CapitalUpsilon]`

---

## Box Expression Syntax in Strings

Inline typeset expressions in WL strings use `\!\(...\)`:

```mathematica
(* Superscript: x² *)
"\!\(\*SuperscriptBox[\(x\), \(2\)]\)"

(* Subscript: x_n *)
"\!\(\*SubscriptBox[\(x\), \(n\)]\)"

(* Fraction: a/b *)
"\!\(\*FractionBox[\(a\), \(b\)]\)"

(* Overscript (for antiparticle bar): q̄ *)
"\!\(\*OverscriptBox[\(q\), \("-"\)]\)"
```

### CRITICAL: Overscript / Antiparticle Notation

**Never** use `\(_\)` as the overscript — inside `\(\)`, `_` is the WL Pattern/Blank symbol, NOT the underscore character:

```mathematica
(* WRONG — _ resolves to WL Pattern, not a bar *)
"\!\(\*OverscriptBox[\(q\), \(_\)]\)"

(* CORRECT — quoted "-" string renders as a clean bar above the letter *)
"\!\(\*OverscriptBox[\(q\), \("-"\)]\)"
```

For nested notation like B̄_s:
```mathematica
(* SubscriptBox wrapping an OverscriptBox *)
"\!\(\*SubscriptBox[\(\!\(\*OverscriptBox[\(B\), \("-"\)]\)\), \(s\)]\)"
```

### J^PC Notation

```mathematica
(* WRONG — puts "^{PC}" as base with empty exponent *)
"J\!\(\*SuperscriptBox[\(^{PC}\),\(\)]\)"

(* CORRECT — J as base, PC as superscript *)
"\!\(\*SuperscriptBox[\(J\), \(PC\)]\)"
```

---

## PDF Export Gotchas

### Export path — `$InputFileName` is empty in wolframscript

```mathematica
(* WRONG — DirectoryName[$InputFileName] returns "" in wolframscript *)
outputPath = FileNameJoin[{DirectoryName[$InputFileName], "file.pdf"}]

(* CORRECT — hardcode the full path *)
outputPath = "C:\\TayyabMainWork\\file.pdf"
```

### Cell construction pattern for styled PDF notebooks

```mathematica
(* Always build cells with TextData[StyleBox[...]] for inline content *)
Cell[TextData[StyleBox["text", FontSize->12, FontFamily->"Times New Roman"]], "Text",
  CellMargins -> {{72, 72}, {4, 4}}]

(* Export *)
Export["C:\\path\\file.pdf", notebookObject]
```

---

## Tested Working Pattern (PDF generation script skeleton)

```mathematica
(* Define colours *)
navyBlue = RGBColor[0.07, 0.20, 0.48];

(* Build notebook *)
doc = Notebook[{
  Cell[TextData[StyleBox["Title", FontSize->30, FontWeight->"Bold",
    FontFamily->"Georgia", FontColor->navyBlue]],
    "Text", TextAlignment->Center, CellMargins->{{72,72},{28,6}}]
}, StyleDefinitions -> "Default.nb",
  PrintingOptions -> {
    "PaperSize" -> {612, 792},
    "PrintingMargins" -> {{54,54},{54,54}},
    "PrintingStyleEnvironment" -> "Printout"}]

Export["C:\\TayyabMainWork\\output.pdf", doc]
```
