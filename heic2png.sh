#!/usr/bin/env bash
# Convert all HEIC files in a directory (default: ~/Downloads) to PNG.
# Deletes the original .heic file only after a successful conversion.

set -u

TARGET_DIR="${1:-$HOME/Downloads}"

if [[ ! -d "$TARGET_DIR" ]]; then
  echo "Error: directory not found: $TARGET_DIR" >&2
  exit 1
fi

shopt -s nullglob nocaseglob

converted=0
failed=0
skipped=0

for heic in "$TARGET_DIR"/*.heic; do
  base="${heic%.*}"
  png="${base}.png"

  if [[ -e "$png" ]]; then
    echo "Skip (PNG already exists): $heic"
    ((skipped++))
    continue
  fi

  echo "Converting: $heic"
  if sips -s format png "$heic" --out "$png" >/dev/null 2>&1 && [[ -s "$png" ]]; then
    rm -f -- "$heic"
    echo "  -> $png (deleted original)"
    ((converted++))
  else
    echo "  !! Conversion failed for: $heic" >&2
    rm -f -- "$png" 2>/dev/null
    ((failed++))
  fi
done

echo
echo "Done. Converted: $converted, Skipped: $skipped, Failed: $failed"
exit $(( failed > 0 ? 1 : 0 ))
