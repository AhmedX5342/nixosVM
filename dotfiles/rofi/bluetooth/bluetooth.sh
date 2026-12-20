#!/usr/bin/env bash

theme="$HOME/.config/rofi/bluetooth/style-1.rasi"
scan_seconds=8
msg=""
scanned=0

menu() { # $1 = prompt, $2 = message, rest = extra rofi args
    local prompt="$1" mesg="$2"; shift 2
    rofi -dmenu -i -no-custom -p "$prompt" -mesg "$mesg" -theme "$theme" "$@"
}

escape() { sed 's/&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g' <<< "$1"; }

powered() { bluetoothctl show | grep -q "Powered: yes"; }
has() { bluetoothctl info "$1" | grep -q "$2: yes"; }

# BlueZ uses AA-BB-CC-DD-EE-FF as the name when a device has none
unnamed() { [[ -z "$1" || "$1" =~ ^([0-9A-Fa-f]{2}[-:]){5}[0-9A-Fa-f]{2}$ ]]; }

scan() {
    rofi -e "󰂯  Scanning for devices…" -theme "$theme" &
    local pid=$!
    bluetoothctl --timeout "$scan_seconds" scan on >/dev/null 2>&1
    kill "$pid" 2>/dev/null
    wait "$pid" 2>/dev/null
    scanned=1
}

pair_device() {
    # keep discovery running so BlueZ does not drop the unpaired device
    bluetoothctl --timeout 20 scan on >/dev/null 2>&1 &
    local scan_pid=$!
    sleep 2
    bluetoothctl --agent NoInputNoOutput pair "$1" >/dev/null 2>&1
    if has "$1" Paired; then
        bluetoothctl trust "$1" >/dev/null 2>&1
        bluetoothctl connect "$1" >/dev/null 2>&1
    fi
    kill "$scan_pid" 2>/dev/null
}

device_menu() {
    local mac="$1" name="$2" status="" chosen items
    while true; do
        if has "$mac" Paired; then
            items=()
            if has "$mac" Connected; then items+=("󰂲  Disconnect"); else items+=("󰂱  Connect"); fi
            if has "$mac" Trusted; then items+=("󰦞  Untrust"); else items+=("󰕥  Trust"); fi
            items+=("󰆴  Forget device")
        else
            items=("󰐕  Pair and connect")
        fi
        items+=("󰁍  Back")

        chosen=$(printf '%s\n' "${items[@]}" |
            menu "$name" "${status:-$(escape "$name")}") || return
        status=""

        case "$chosen" in
            *Disconnect)
                bluetoothctl disconnect "$mac" >/dev/null 2>&1
                has "$mac" Connected && status="Could not disconnect" ;;
            *"Pair and connect")
                pair_device "$mac"
                has "$mac" Connected || status="Pairing or connection failed" ;;
            *Connect)
                bluetoothctl connect "$mac" >/dev/null 2>&1
                sleep 1
                has "$mac" Connected || status="Connection failed. Is the device on?" ;;
            *Untrust) bluetoothctl untrust "$mac" >/dev/null 2>&1 ;;
            *Trust)   bluetoothctl trust "$mac" >/dev/null 2>&1 ;;
            *"Forget device") bluetoothctl remove "$mac" >/dev/null 2>&1; return ;;
            *) return ;;
        esac
    done
}

while true; do
    if ! powered; then
        echo "󰂯  Turn Bluetooth on" |
            menu "Bluetooth" "${msg:-Bluetooth is off}" >/dev/null || exit 0
        rfkill unblock bluetooth 2>/dev/null
        msg=""
        bluetoothctl power on >/dev/null 2>&1 || msg="Could not power on"
        sleep 1
        continue
    fi

    labels=("󰑐  Scan for devices" "󰂲  Turn Bluetooth off")
    macs=("" "")
    names=("" "")
    declare -A is_paired=()

    mapfile -t paired < <(bluetoothctl devices Paired | sed -n 's/^Device //p')
    for line in "${paired[@]}"; do
        mac=${line%% *} name=${line#* }
        unnamed "$name" && name="Unknown device"
        is_paired[$mac]=1
        if has "$mac" Connected; then label="󰂱  $name  (connected)"; else label="󰂯  $name"; fi
        labels+=("$label") macs+=("$mac") names+=("$name")
    done

    if (( scanned )); then
        mapfile -t found < <(bluetoothctl devices | sed -n 's/^Device //p')
        new=0
        for line in "${found[@]}"; do
            mac=${line%% *} name=${line#* }
            [[ -n "${is_paired[$mac]}" ]] && continue
            unnamed "$name" && continue
            labels+=("󰐕  $name") macs+=("$mac") names+=("$name")
            new=1
        done
        (( new )) || { labels+=("No new devices found"); macs+=(""); names+=(""); }
    fi

    i=$(printf '%s\n' "${labels[@]}" |
        menu "Bluetooth" "${msg:-Bluetooth is on}" -format i) || exit 0
    msg=""

    case "$i" in
        0) scan ;;
        1) bluetoothctl power off >/dev/null 2>&1; exit 0 ;;
        *) [[ -n "${macs[$i]}" ]] && device_menu "${macs[$i]}" "${names[$i]}" ;;
    esac
done
