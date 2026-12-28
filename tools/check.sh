#!/usr/bin/env bash
# Runs every check that CI runs. Usage: tools/check.sh
# Needs: godot 4.8 on PATH (or GODOT=/path/to/godot) and gdtoolkit (pip install -r tools/requirements.txt)
set -euo pipefail
cd "$(dirname "$0")/.."
GODOT="${GODOT:-godot}"

step() { printf '\n== %s\n' "$1"; }

# Runs Godot and fails when it prints an engine or script error, because it can still exit 0.
godot_clean() {
	local log status=0
	log="$(mktemp)"
	"$GODOT" "$@" >"$log" 2>&1 || status=$?
	cat "$log"
	if grep -qE '^(SCRIPT ERROR|ERROR|USER ERROR|USER SCRIPT ERROR):' "$log"; then status=1; fi
	rm -f "$log"
	return "$status"
}

# Keep Godot from importing build output.
mkdir -p build captures && touch build/.gdignore captures/.gdignore

step "Format"
gdformat --check src tests tools
step "Lint"
gdlint src tests tools
if command -v node >/dev/null; then
	step "Browser controller fix"
	node --test tools/web/test_controller_fix.js
fi
step "Import"
godot_clean --headless --import
step "Scripts load with full typing"
godot_clean --headless -s tools/check_scripts.gd
step "Main scene starts"
godot_clean --headless --quit-after 30
step "Tests"
"$GODOT" --headless -s addons/gut/gut_cmdln.gd -gjunit_xml_file=res://build/test-results.xml
# A test file that fails to load is skipped by GUT, so make sure every file ran.
expected="$(find tests -name 'test_*.gd' | wc -l)"
ran="$(grep -oE '<testsuite name="[^"]*' build/test-results.xml | sort -u | wc -l)"
if [ "$expected" != "$ran" ]; then
	echo "Only $ran of $expected test files ran" >&2
	exit 1
fi
step "Ten minutes of scripted play"
tools/soak.sh 10
step "Leviathan lives"
# This player slows down to listen, which is the skill the game asks for.
tools/leviathan_lives.sh 2 0.75 pause
step "Test players finish short games"
tools/bots.sh --seeds 1 --minutes 1 --only all --out build/bots-check
printf '\nAll checks passed.\n'
