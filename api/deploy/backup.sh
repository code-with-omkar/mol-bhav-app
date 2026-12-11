#!/usr/bin/env bash
# Nightly database backup. Keeps the last KEEP_DAYS dumps on the server; copy them off the server too.
# Schedule (crontab -e):  30 20 * * * bash $HOME/molbhav/backup.sh >> $HOME/molbhav/backup.log 2>&1
#   (20:30 UTC is 02:00 in India)
# To send each dump elsewhere, set BACKUP_REMOTE to an rclone destination, e.g. BACKUP_REMOTE=myremote:molbhav
set -euo pipefail
umask 077 # The dumps hold personal data.

BACKUP_DIR="${BACKUP_DIR:-$HOME/molbhav/backups}"
KEEP_DAYS="${KEEP_DAYS:-14}"
mkdir -p "$BACKUP_DIR"

file="$BACKUP_DIR/molbhav-$(date -u +%Y%m%d-%H%M).dump"
trap 'rm -f "$file.part"' EXIT
docker exec molbhav-postgres pg_dump -Fc -U molbhav -d molbhav > "$file.part"
# A dump that cannot be listed is not a backup.
docker exec -i molbhav-postgres pg_restore --list < "$file.part" > /dev/null
mv "$file.part" "$file"

if [ -n "${BACKUP_REMOTE:-}" ]; then
  rclone copy "$file" "$BACKUP_REMOTE"
fi

# Only after a good new dump, so a failing job never removes the last good ones.
find "$BACKUP_DIR" -name 'molbhav-*.dump' -mtime +"$KEEP_DAYS" -delete
echo "$(date -u +%FT%TZ) saved $file ($(du -h "$file" | cut -f1))"
