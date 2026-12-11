#requires -Version 5.1
[CmdletBinding()]
param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]] $Arguments
)

$ErrorActionPreference = 'Stop'

$scriptDir = $PSScriptRoot
$repoRoot = Split-Path -Parent $scriptDir
Set-Location -LiteralPath $repoRoot

$venvPython = Join-Path $repoRoot '.venv\Scripts\python.exe'
if (Test-Path -LiteralPath $venvPython) {
    $python = $venvPython
}
else {
    $command = Get-Command python -ErrorAction SilentlyContinue
    if ($null -eq $command) {
        [Console]::Error.WriteLine('Python nicht gefunden. Bitte .venv anlegen oder python in den PATH aufnehmen.')
        exit 2
    }
    $python = $command.Source
}

$srcPath = Join-Path $repoRoot 'src'
$separator = [System.IO.Path]::PathSeparator
if ([string]::IsNullOrEmpty($env:PYTHONPATH)) {
    $env:PYTHONPATH = $srcPath
}
else {
    $env:PYTHONPATH = "$srcPath$separator$env:PYTHONPATH"
}

& $python -m adfc_nc @Arguments
exit $LASTEXITCODE
