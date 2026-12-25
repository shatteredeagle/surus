#!/usr/bin/env bash
# Renders real frames, even without a monitor.
# Usage: tools/capture.sh [scene] [scenario script]   (frames land in captures/)
# Without a display it needs xvfb and a software Vulkan driver:
#   apt-get install xvfb mesa-vulkan-drivers
set -euo pipefail
cd "$(dirname "$0")/.."
GODOT="${GODOT:-godot}"
scene="${1:-res://src/hoarder/hoarder_phase.tscn}"
scenario="${2:-res://tools/capture/capture_scenario.gd}"
run=()
if [ "$(uname)" = Linux ] && [ -z "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]; then
	run=(xvfb-run -a -s "-screen 0 1280x720x24")
fi
"$GODOT" --headless --import >/dev/null 2>&1
${run[@]+"${run[@]}"} "$GODOT" --audio-driver Dummy --fixed-fps 30 --resolution "${RESOLUTION:-960x540}" \
	res://tools/capture/capture.tscn -- "scene=$scene" "scenario=$scenario"
