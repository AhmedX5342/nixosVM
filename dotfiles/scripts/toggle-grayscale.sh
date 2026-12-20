#!/usr/bin/env bash

SHADER_PATH="$HOME/.config/picom/shaders/grayscale.glsl"

# Check if picom is currently running with the grayscale shader
if pgrep -f "window-shader-fg $SHADER_PATH" > /dev/null; then
    # Grayscale is ON -> Turn it OFF (Run normal picom)
    pkill picom
    while pgrep -u $UID -x picom >/dev/null; do sleep 0.1; done # Wait for kill
    picom -b
else
    # Grayscale is OFF -> Turn it ON
    pkill picom
    while pgrep -u $UID -x picom >/dev/null; do sleep 0.1; done # Wait for kill
    picom --backend glx --window-shader-fg "$SHADER_PATH" -b
fi
