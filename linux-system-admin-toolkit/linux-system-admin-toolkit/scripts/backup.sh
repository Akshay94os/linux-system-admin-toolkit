#!/bin/bash

CONFIG_FILE="$(cd "$(dirname "$0")/.." && pwd)/config/backup.conf"

if [ ! -f "$CONFIG_FILE" ]; then
    echo "Configuration file not found."
    exit 1
fi

source "$CONFIG_FILE"

mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
BACKUP_FILE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"

if [ ! -d "$SOURCE_DIR" ]; then
    echo "Source directory does not exist: $SOURCE_DIR"
    exit 1
fi

tar -czf "$BACKUP_FILE" "$SOURCE_DIR"

if [ $? -eq 0 ]; then
    echo "Backup completed successfully."
    echo "Created: $BACKUP_FILE"
else
    echo "Backup failed."
    exit 1
fi
