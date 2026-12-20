#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"
source "$SCRIPT_DIR/monitor-utils.sh"

detect_displays
FOCUSED="$(get_focused_workspace)"

if [[ -n "$EXTERNAL_OUTPUT" ]]; then
    configure_both
    for ws in {1..5}; do move_workspace "$ws" "$EXTERNAL_OUTPUT"; done
    for ws in {6..8}; do move_workspace "$ws" "$LAPTOP_OUTPUT"; done
else
    configure_laptop_only
    move_all_workspaces "$LAPTOP_OUTPUT"
fi

restore_workspace "$FOCUSED"
