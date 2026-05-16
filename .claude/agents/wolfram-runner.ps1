# Wolfram Language Agent Executor
# Usage: wolfram-runner.ps1 <script.wl>

param(
    [Parameter(Mandatory=$true, Position=0)]
    [string]$WolframScript
)

$WolframScriptPath = "C:\Program Files\Wolfram Research\Wolfram Engine\14.3\wolframscript.exe"

if (-not (Test-Path $WolframScript)) {
    Write-Host "ERROR: Script not found: $WolframScript"
    exit 1
}

$AbsScriptPath = (Resolve-Path $WolframScript).Path
Write-Host "Executing Wolfram script: $AbsScriptPath"
Write-Host ""

& $WolframScriptPath $AbsScriptPath
$exitCode = $LASTEXITCODE

Write-Host ""
if ($exitCode -eq 0) {
    Write-Host "SUCCESS: Wolfram script completed"
} else {
    Write-Host "FAILED: Exit code $exitCode"
}

exit $exitCode
