#!/usr/bin/env bash
# Builds the browser version into build/web. It uses no threads, because GitHub Pages cannot
# send the headers that threads need.
# Usage: tools/export_web.sh [version label]   (default: dev)
set -euo pipefail
cd "$(dirname "$0")/.."
GODOT="${GODOT:-godot}"
version="${1:-dev}"
rm -rf build/web && mkdir -p build/web && touch build/.gdignore

cp project.godot build/project.godot.bak
trap 'mv build/project.godot.bak project.godot' EXIT
sed -i.tmp "s|^config/version=.*|config/version=\"$version\"|" project.godot && rm -f project.godot.tmp

"$GODOT" --headless --import >/dev/null 2>&1
"$GODOT" --headless --export-release "Web" build/web/index.html 2>&1 | tee build/export-web.log
# Godot can exit 0 after a failed export, so read its output too.
if grep -qE '^(SCRIPT ERROR|ERROR):' build/export-web.log; then
	echo "Export failed" >&2
	exit 1
fi
cp tools/web/controller_fix.js tools/web/controller.html build/web/
# The build label in the address stops browsers from using an old copy of the fix.
sed -i.tmp -e "s|controller_fix.js\"|controller_fix.js?v=$version\"|" -e "s|BUILD_LABEL|$version|" \
	build/web/index.html build/web/controller.html && rm -f build/web/*.tmp
grep -q controller_fix.js build/web/index.html || { echo "The page does not load controller_fix.js" >&2; exit 1; }
for file in index.html index.js index.wasm index.pck; do
	[ -s "build/web/$file" ] || { echo "Export failed: $file is missing" >&2; exit 1; }
done
echo "Built build/web"
