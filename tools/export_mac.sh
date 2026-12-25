#!/usr/bin/env bash
# Builds the Mac app as a zip. Works on Linux; the app gets Godot's built-in ad-hoc signature.
# Usage: tools/export_mac.sh [version label]   (default: dev)
set -euo pipefail
cd "$(dirname "$0")/.."
GODOT="${GODOT:-godot}"
version="${1:-dev}"
out="build/Surus-mac-$version.zip"
mkdir -p build && touch build/.gdignore

cp project.godot build/project.godot.bak
trap 'mv build/project.godot.bak project.godot' EXIT
sed -i.tmp "s|^config/version=.*|config/version=\"$version\"|" project.godot && rm -f project.godot.tmp

"$GODOT" --headless --import >/dev/null 2>&1
"$GODOT" --headless --export-release "macOS" "$out" 2>&1 | tee build/export.log
# Godot can exit 0 after a failed export, so read its output too.
if grep -qE '^(SCRIPT ERROR|ERROR):' build/export.log || [ ! -s "$out" ]; then
	echo "Export failed" >&2
	exit 1
fi
python3 tools/check_mac_app.py "$out"

# Start the exported game data with the local engine, to catch files left out of the export.
unzip -qoj "$out" '*/Resources/Surus.pck' -d build
(cd build && "$GODOT" --headless --main-pack Surus.pck --quit-after 60) 2>&1 | tee build/smoke.log
if grep -qE '^(SCRIPT ERROR|ERROR):' build/smoke.log; then
	echo "The exported game printed errors" >&2
	exit 1
fi
echo "Built $out"
