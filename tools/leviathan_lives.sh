#!/usr/bin/env bash
# Lives leviathan lives with scripted players, faster than real time.
# Usage: tools/leviathan_lives.sh [lives of each kind]   (default 3)
set -euo pipefail
cd "$(dirname "$0")/.."
GODOT="${GODOT:-godot}"
log="$(mktemp)"
trap 'rm -f "$log"' EXIT
"$GODOT" --headless --fixed-fps 60 -s tools/leviathan_lives.gd -- "${1:-3}" 2>&1 | tee "$log"
if grep -qE '^(SCRIPT ERROR|ERROR):|LIVES FAILED' "$log"; then exit 1; fi
