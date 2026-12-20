#!/usr/bin/env bash

detect_displays() {
    local xr
    xr="$(xrandr --query)"

    # No early `exit` in awk: it would SIGPIPE xrandr under pipefail.
    LAPTOP_OUTPUT="$(awk '!f && $1 ~ /^eDP-/ && $2 == "connected" { print $1; f=1 }' <<<"$xr")"
    EXTERNAL_OUTPUT="$(awk '!f && $1 ~ /^HDMI-/ && $2 == "connected" { print $1; f=1 }' <<<"$xr")"

    if [[ -z "$LAPTOP_OUTPUT" ]]; then
        echo "Error: No connected eDP display found." >&2
        return 1
    fi
}

configure_both() {
    xrandr \
        --output "$EXTERNAL_OUTPUT" --mode 1920x1080 --rate 60 --pos 1920x0 --primary \
        --output "$LAPTOP_OUTPUT"   --mode 1920x1080 --rate 144 --pos 0x0
}

configure_external_only() {
    xrandr \
        --output "$EXTERNAL_OUTPUT" --mode 1920x1080 --rate 60 --pos 0x0 --primary \
        --output "$LAPTOP_OUTPUT" --off
}

configure_laptop_only() {
    xrandr --output "$LAPTOP_OUTPUT" --mode 1920x1080 --rate 144 --pos 0x0 --primary
}

move_workspace() {
    i3-msg -q "workspace number $1; move workspace to output $2" || true
}

# Move every existing workspace to one output.
move_all_workspaces() {
    local output="$1" ws
    local -a nums
    mapfile -t nums < <(i3-msg -t get_workspaces | jq -r '.[].num')
    for ws in "${nums[@]}"; do
        move_workspace "$ws" "$output"
    done
}

get_focused_workspace() {
    i3-msg -t get_workspaces | jq -r '.[] | select(.focused).num'
}

restore_workspace() {
    [[ -n "${1:-}" ]] && i3-msg -q "workspace number $1" || true
}
