#!/usr/bin/env bash
# Pack the canvas source in ./src into an importable .msapp
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
mkdir -p "$ROOT/out"

echo "Packing ./src -> ./out/MegsWorkDashboard.msapp"
pac canvas pack \
  --sources "$ROOT/src" \
  --msapp "$ROOT/out/MegsWorkDashboard.msapp" \
  --layout Experimental \
  --overwrite

echo "Done. Import out/MegsWorkDashboard.msapp via make.powerapps.com (see docs/04-build-and-import.md)."
