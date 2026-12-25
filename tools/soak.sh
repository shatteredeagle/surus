#!/usr/bin/env bash
# Plays the hoarder phase with a scripted player, faster than real time.
# Usage: tools/soak.sh [game minutes]   (default 10)
set -euo pipefail
cd "$(dirname "$0")/.."
GODOT="${GODOT:-godot}"
log="$(mktemp)"
trap 'rm -f "$log"' EXIT
"$GODOT" --headless --fixed-fps 60 -s tools/soak.gd -- "${1:-10}" 2>&1 | tee "$log"
if grep -qE '^(SCRIPT ERROR|ERROR):|SOAK FAILED' "$log"; then exit 1; fi
