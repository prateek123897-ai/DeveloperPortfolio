#!/bin/bash

# Author: Prateek Goswami

SOURCE="$1"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
LOG_FILE="$BACKUP_DIR/backup.log"

if [ -z "$SOURCE" ]; then
    echo "Error: Please provide a source folder."
    echo "Usage: ./ShellScripts/backup.sh <folder_path>"
    exit 1
fi

if [ ! -d "$SOURCE" ]; then
    echo "Error: Source folder does not exist."
    exit 1
fi

mkdir -p "$BACKUP_DIR"

ARCHIVE="backup_$TIMESTAMP.tar.gz"

if tar -czf "$BACKUP_DIR/$ARCHIVE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
    SIZE=$(du -h "$BACKUP_DIR/$ARCHIVE" | cut -f1)

    echo "$TIMESTAMP - SUCCESS - $ARCHIVE - $SIZE" >> "$LOG_FILE"

    echo "Backup completed successfully!"
    echo "Archive: $ARCHIVE"
    echo "Size: $SIZE"
else
    echo "$TIMESTAMP - FAILED" >> "$LOG_FILE"
    echo "Backup failed."
    exit 1
fi
