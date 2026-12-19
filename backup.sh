#!/usr/bin/env bash
# Create a timestamped .tar.gz backup of a folder and keep only the newest N backups.
# Usage: ./backup.sh SOURCE_DIR BACKUP_DIR [KEEP]     (KEEP defaults to 5)
set -euo pipefail

if [ $# -lt 2 ]; then
  echo "Usage: $0 SOURCE_DIR BACKUP_DIR [KEEP]" >&2
  exit 1
fi

source_dir="${1%/}"
backup_dir="$2"
keep="${3:-5}"

[ -d "$source_dir" ] || { echo "Source folder not found: $source_dir" >&2; exit 1; }
mkdir -p "$backup_dir"

name="$(basename "$source_dir")"
archive="$backup_dir/${name}_$(date +%Y%m%d_%H%M%S).tar.gz"

tar -czf "$archive" -C "$(dirname "$source_dir")" "$name"
echo "Backup created: $archive ($(du -h "$archive" | cut -f1))"

# Delete the oldest backups of this folder beyond the newest $keep
# shellcheck disable=SC2012
ls -1t "$backup_dir/${name}_"*.tar.gz 2>/dev/null | tail -n +"$((keep + 1))" | while read -r old; do
  echo "Removing old backup: $old"
  rm -- "$old"
done
