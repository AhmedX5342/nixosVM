
#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(dirname "$(readlink -f "$0")")"
PRAYER_DATA=$("$SCRIPT_DIR/prayer-times.sh")

to_12h() {
    date -d "$1" '+%-I:%M %p'
}

for prayer in Fajr Sunrise Dhuhr Asr Maghrib Isha; do
    TIME=$(jq -r --arg prayer "$prayer" '.data.timings[$prayer] // empty' <<< "$PRAYER_DATA")

    if [[ -z "$TIME" ]]; then
        TIME="N/A"
    else
        TIME=$(to_12h "$TIME")
    fi

    case "$prayer" in
        Fajr)    echo "FAJR='$TIME'" ;;
        Sunrise) echo "SUNRISE='$TIME'" ;;
        Dhuhr)   echo "DHUHR='$TIME'" ;;
        Asr)     echo "ASR='$TIME'" ;;
        Maghrib) echo "MAGHRIB='$TIME'" ;;
        Isha)    echo "ISHA='$TIME'" ;;
    esac
done

