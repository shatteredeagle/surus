#!/usr/bin/env bash
# Test players play many games side by side, and each hazard is compared with none.
# Usage: tools/bots.sh [--seeds 12] [--minutes 5] [--jobs N] [--only clay,all] [--out build/bots]
set -euo pipefail
cd "$(dirname "$0")/.."
"${GODOT:-godot}" --headless --import >/dev/null 2>&1
exec python3 tools/bots/run_bots.py "$@"
