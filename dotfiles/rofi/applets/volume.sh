#!/usr/bin/env bash
source "$HOME/.config/rofi/applets/shared/theme.bash"
theme="$type/volume.rasi"

level() { amixer get "$1" | grep -o '[0-9]*%' | head -n1; }
is_on() { amixer get "$1" | grep -q '\[on\]'; }

active=() urgent=()
if is_on Master; then active+=(1); speaker="󰖁  Mute"; else urgent+=(1); speaker="󰕾  Unmute"; fi
if is_on Capture; then active+=(3); mic="󰍭  Mute mic"; else urgent+=(3); mic="󰍬  Unmute mic"; fi

args=()
(( ${#active[@]} )) && args+=(-a "$(IFS=,; echo "${active[*]}")")
(( ${#urgent[@]} )) && args+=(-u "$(IFS=,; echo "${urgent[*]}")")

chosen=$(printf '%s\n' "󰝝  Increase" "$speaker" "󰝞  Decrease" "$mic" "󰒓  Settings" |
    rofi -dmenu -i -no-custom -format i -p "Volume" \
        -mesg "Speaker: $(level Master), Mic: $(level Capture)" \
        "${args[@]}" -theme "$theme")

case "$chosen" in
    0) amixer -Mq set Master 5%+ unmute ;;
    1) amixer -q set Master toggle ;;
    2) amixer -Mq set Master 5%- unmute ;;
    3) amixer -q set Capture toggle ;;
    4) pavucontrol ;;
esac
