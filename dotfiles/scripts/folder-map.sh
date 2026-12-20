#!/usr/bin/env bash

set -euo pipefail

if [[ $# -lt 1 || $# -gt 2 ]]; then
    echo "Usage: $0 <folder> [output-file]" >&2
    exit 1
fi

ROOT="${1%/}"
OUTPUT="${2:-}"

if [[ ! -d "$ROOT" ]]; then
    echo "Error: '$ROOT' is not a directory." >&2
    exit 1
fi

ROOT="$(cd "$ROOT" && pwd -P)"

generate_map() {
    local dir="$1"
    local prefix="$2"
    local -a entries=()
    local entry
    local i=0

    # Include hidden files and folders; exclude . and ..
    while IFS= read -r -d '' entry; do
        entries+=("$entry")
    done < <(
        find "$dir" -mindepth 1 -maxdepth 1 -print0 | sort -z
    )

    for entry in "${entries[@]}"; do
        ((i += 1))

        local name="${entry##*/}"
        local is_last=false

        [[ "$i" -eq "${#entries[@]}" ]] && is_last=true

        if [[ "$is_last" == true ]]; then
            printf '%s└── %s\n' "$prefix" "$name"
        else
            printf '%s├── %s\n' "$prefix" "$name"
        fi

        if [[ -d "$entry" && ! -L "$entry" ]]; then
            if [[ "$is_last" == true ]]; then
                generate_map "$entry" "${prefix}    "
            else
                generate_map "$entry" "${prefix}│   "
            fi
        fi
    done
}

if [[ -n "$OUTPUT" ]]; then
    {
        printf '%s\n' "$ROOT"
        generate_map "$ROOT" ""
    } > "$OUTPUT"

    echo "Folder map saved to: $OUTPUT"
else
    printf '%s\n' "$ROOT"
    generate_map "$ROOT" ""
fi
