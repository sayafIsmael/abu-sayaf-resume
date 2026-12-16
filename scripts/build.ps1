# Build the resume and cover letter with Tectonic. Used by the editor recipe and from the terminal.
$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot

$candidates = @(
    (Join-Path $env:LOCALAPPDATA "Programs\Tectonic\tectonic.exe"),
    (Join-Path $env:USERPROFILE ".cargo\bin\tectonic.exe")
)

$tectonic = $candidates | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $tectonic) {
    $cmd = Get-Command tectonic -ErrorAction SilentlyContinue
    if ($cmd) { $tectonic = $cmd.Source }
}

if (-not $tectonic) {
    throw "Tectonic was not found. Install it to $env:LOCALAPPDATA\Programs\Tectonic\tectonic.exe or put tectonic on PATH."
}

foreach ($document in 'resume', 'abu-sayaf-cover-letter') {
    $tex = Join-Path $root "$document.tex"
    & $tectonic --synctex --keep-logs --keep-intermediates --outdir $root $tex
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

    Write-Host "Wrote $(Join-Path $root "$document.pdf")"
}
