#!/usr/bin/env bash
# Unpack a .msapp (exported from Studio) back into ./src so git stays in sync
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MSAPP="${1:-$ROOT/out/MegsWorkDashboard.msapp}"

echo "Unpacking $MSAPP -> ./src"
pac canvas unpack \
  --msapp "$MSAPP" \
  --sources "$ROOT/src"

echo "Done. Review with 'git diff' and commit."
