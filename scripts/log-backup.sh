#!/bin/bash
# log-backup.sh - Daily log backup with compression and rotation
# Usage: ./log-backup.sh [log_dir] [backup_dir] [keep_days]

LOG_DIR="${1:-/var/log}"
BACKUP_DIR="${2:-/var/backups/logs}"
KEEP_DAYS="${3:-7}"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
BACKUP_FILE="$BACKUP_DIR/logs_$DATE.tar.gz"

# Create backup directory if missing
mkdir -p "$BACKUP_DIR"

# Compress logs
tar -czf "$BACKUP_FILE" "$LOG_DIR" 2>/dev/null
echo "Backup created: $BACKUP_FILE"

# Rotate - delete backups older than KEEP_DAYS
find "$BACKUP_DIR" -name "*.tar.gz" -mtime +$KEEP_DAYS -delete
echo "Old backups removed (older than $KEEP_DAYS days)"

# Show current backups
echo "Current backups:"
ls -lh "$BACKUP_DIR"
