#!/usr/bin/env bash

status() {
    if [ "$(pactl get-source-mute @DEFAULT_SOURCE@ | awk '{print $2}')" = "yes" ]; then
        echo "󰍭 "
    else
        echo "󰍬 "
    fi
}

case "$1" in
    toggle)
        pactl set-source-mute @DEFAULT_SOURCE@ toggle
        ;;
    status)
        status
        ;;
    watch)
        status
        pactl subscribe | grep --line-buffered "on source #" | while read -r _; do
            status
        done
        ;;
esac
