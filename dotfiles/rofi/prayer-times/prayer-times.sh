
#!/usr/bin/env bash
set -euo pipefail

LATITUDE="30.0444"
LONGITUDE="31.2357"
METHOD=5

CACHE_DIR="$HOME/.cache"
CACHE_FILE="$CACHE_DIR/prayer_times.json"
CACHE_TIME=3600

mkdir -p "$CACHE_DIR"

fetch_prayer_times() {
    curl --fail --silent --show-error --location \
        --connect-timeout 10 \
        --max-time 15 \
        "https://api.aladhan.com/v1/timingsByCity?city=Cairo&country=Egypt&method=$METHOD"
}

# Use cached data if it is less than one hour old.
if [[ -s "$CACHE_FILE" ]]; then
    CACHE_AGE=$(( $(date +%s) - $(stat -c %Y "$CACHE_FILE") ))

    if (( CACHE_AGE < CACHE_TIME )) &&
       jq -e '.code == 200 and .data.timings.Fajr' "$CACHE_FILE" >/dev/null; then
        cat "$CACHE_FILE"
        exit 0
    fi
fi

# Fetch fresh data.
RESPONSE=$(fetch_prayer_times) || RESPONSE=""

if [[ -n "$RESPONSE" ]] &&
   jq -e '.code == 200 and .data.timings.Fajr' <<< "$RESPONSE" >/dev/null; then
    printf '%s\n' "$RESPONSE" > "$CACHE_FILE"
    printf '%s\n' "$RESPONSE"
    exit 0
fi

# Fall back to an existing cache if the API is unavailable.
if [[ -s "$CACHE_FILE" ]] &&
   jq -e '.code == 200 and .data.timings.Fajr' "$CACHE_FILE" >/dev/null; then
    cat "$CACHE_FILE"
    exit 0
fi

echo "Unable to retrieve prayer times from Aladhan API." >&2
exit 1

