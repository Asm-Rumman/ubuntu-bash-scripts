#!/usr/bin/env bash
# Find (and optionally delete) old files in a folder, e.g. ~/Downloads or /tmp.
# Usage: ./cleanup.sh FOLDER [DAYS] [--delete]     DAYS defaults to 30
# Without --delete it only lists what would be removed.
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 FOLDER [DAYS] [--delete]" >&2
  exit 1
fi

folder="$1"
days="${2:-30}"
mode="${3:-}"

[ -d "$folder" ] || { echo "Folder not found: $folder" >&2; exit 1; }
case "$days" in ''|*[!0-9]*) echo "DAYS must be a number" >&2; exit 1;; esac

echo "Files in $folder not modified for $days+ days:"
count=0
while IFS= read -r -d '' file; do
  echo "  $file"
  count=$((count + 1))
  if [ "$mode" = "--delete" ]; then rm -- "$file"; fi
done < <(find "$folder" -type f -mtime "+$days" -print0)

if [ "$mode" = "--delete" ]; then
  echo "Deleted $count file(s)."
else
  echo "$count file(s) found. Re-run with --delete to remove them."
fi
