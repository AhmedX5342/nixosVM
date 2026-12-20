#!/usr/bin/env bash
set -euo pipefail
SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"
source "$SCRIPT_DIR/monitor-utils.sh"

detect_displays

if [[ -n "$EXTERNAL_OUTPUT" ]]; then
    configure_both
    move_all_workspaces "$EXTERNAL_OUTPUT"
    move_workspace 6 "$LAPTOP_OUTPUT"
else
    configure_laptop_only
    move_all_workspaces "$LAPTOP_OUTPUT"
fi

i3-msg -q "workspace number 6"
if ! pgrep -x virt-manager >/dev/null; then
    virt-manager >/dev/null 2>&1 &
fi
