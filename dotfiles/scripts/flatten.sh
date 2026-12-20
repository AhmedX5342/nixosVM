#!/usr/bin/env bash
#
# flatten-copy.sh
# Copies every file from a root folder (including all nested subfolders)
# into a single destination folder, with no subfolder structure.
#
# Usage:
#   ./flatten-copy.sh <root_folder> <destination_folder>
#
# Example:
#   ./flatten-copy.sh src all_files
#
# If two files share the same name (e.g. index.ts in different folders),
# the later ones are renamed with a numeric suffix so nothing is overwritten:
#   index.ts, index_1.ts, index_2.ts ...

set -euo pipefail

if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <root_folder> <destination_folder>"
  exit 1
fi

ROOT="${1%/}"
DEST="${2%/}"

if [ ! -d "$ROOT" ]; then
  echo "Error: root folder '$ROOT' does not exist or is not a directory."
  exit 1
fi

mkdir -p "$DEST"

# Resolve absolute paths so we can skip the destination if it lives inside the root
ROOT_ABS="$(cd "$ROOT" && pwd)"
DEST_ABS="$(cd "$DEST" && pwd)"

copied=0
renamed=0

while IFS= read -r -d '' file; do
  # Skip anything already inside the destination folder
  case "$file" in
    "$DEST_ABS"/*) continue ;;
  esac

  name="$(basename "$file")"
  target="$DEST_ABS/$name"

  # Handle name collisions by appending _1, _2, ...
  if [ -e "$target" ]; then
    base="${name%.*}"
    ext=""
    if [[ "$name" == *.* && "$name" != .* ]]; then
      ext=".${name##*.}"
    else
      base="$name"
    fi

    i=1
    while [ -e "$DEST_ABS/${base}_${i}${ext}" ]; do
      i=$((i + 1))
    done
    target="$DEST_ABS/${base}_${i}${ext}"
    renamed=$((renamed + 1))
  fi

  cp "$file" "$target"
  copied=$((copied + 1))
done < <(find "$ROOT_ABS" -type f -print0)

echo "Done. Copied $copied file(s) to '$DEST' ($renamed renamed due to name collisions)."
