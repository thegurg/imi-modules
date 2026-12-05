#!/usr/bin/env bash
# Sync modules from imi-core into this repository during development.
set -euo pipefail

CORE="${IMI_CORE_DIR:-/home/persius/dev/imi-core}"
HERE="$(cd "$(dirname "$0")/.." && pwd)"

if [ ! -d "$CORE/modules" ]; then
  echo "error: $CORE/modules not found (set IMI_CORE_DIR)" >&2
  exit 1
fi

echo "Syncing $CORE/modules → $HERE/modules"
rm -rf "$HERE/modules"
cp -r "$CORE/modules" "$HERE/modules"
echo "Done. Review with: git -C $HERE status"
