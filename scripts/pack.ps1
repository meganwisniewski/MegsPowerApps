# Pack the canvas source in .\src into an importable .msapp
$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$out  = Join-Path $root "out"
New-Item -ItemType Directory -Force -Path $out | Out-Null

Write-Host "Packing .\src -> .\out\MegsWorkDashboard.msapp"
pac canvas pack `
  --sources (Join-Path $root "src") `
  --msapp   (Join-Path $out  "MegsWorkDashboard.msapp") `
  --layout Experimental `
  --overwrite

Write-Host "Done. Import out\MegsWorkDashboard.msapp via make.powerapps.com (see docs/04-build-and-import.md)."
