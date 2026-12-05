
#!/bin/bash

# Author: Ansh Dharwal
# Purpose: Create compressed folder backups

if [ -z "$1" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

if [ ! -d "$1" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
FILENAME="backup_${TIMESTAMP}.tar.gz"
BACKUP_PATH="$BACKUP_DIR/$FILENAME"

if tar -czf "$BACKUP_PATH" -C "$(dirname "$1")" "$(basename "$1")"; then
    SIZE=$(du -h "$BACKUP_PATH" | awk '{print $1}')

    echo "Backup created successfully!"
    echo "Filename: $FILENAME"
    echo "Size: $SIZE"

    echo "$(date) - SUCCESS: $FILENAME ($SIZE)" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup failed."
    echo "$(date) - FAILED: $FILENAME" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
