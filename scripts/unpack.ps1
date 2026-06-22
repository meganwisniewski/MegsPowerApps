# Unpack a .msapp (exported from Studio) back into .\src so git stays in sync
$ErrorActionPreference = "Stop"

$root  = Split-Path -Parent $PSScriptRoot
$msapp = if ($args.Count -ge 1) { $args[0] } else { Join-Path $root "out\MegsWorkDashboard.msapp" }

Write-Host "Unpacking $msapp -> .\src"
pac canvas unpack `
  --msapp   $msapp `
  --sources (Join-Path $root "src")

Write-Host "Done. Review with 'git diff' and commit."
