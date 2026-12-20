#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"
source "$SCRIPT_DIR/monitor-utils.sh"

detect_displays
FOCUSED="$(get_focused_workspace)"

if [[ -n "$EXTERNAL_OUTPUT" ]]; then
    configure_external_only
    move_all_workspaces "$EXTERNAL_OUTPUT"
else
    configure_laptop_only
    move_all_workspaces "$LAPTOP_OUTPUT"
fi

restore_workspace "$FOCUSED"
