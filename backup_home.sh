#!/usr/bin/env bash
set -euo pipefail

# backup_home.sh
# Create a compressed tarball of /home and delete backups older than 7 days.
# Usage: ./backup_home.sh [backup_dir]

BACKUP_DIR="${1:-/var/backups}"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)

mkdir -p "$BACKUP_DIR"

echo "Starting backup of /home to $BACKUP_DIR/home_backup_$TIMESTAMP.tar.gz"
tar -czf "$BACKUP_DIR/home_backup_$TIMESTAMP.tar.gz" /home

echo "Removing backups older than 7 days in $BACKUP_DIR"
find "$BACKUP_DIR" -type f -name "home_backup_*.tar.gz" -mtime +7 -print -delete

echo "Backup complete: $BACKUP_DIR/home_backup_$TIMESTAMP.tar.gz"
