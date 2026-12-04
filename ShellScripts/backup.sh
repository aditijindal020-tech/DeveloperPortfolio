#!/bin/bash

# Author: Aditi Jindal

BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
SOURCE="$1"

# Check if an argument was provided
if [ -z "$SOURCE" ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

# Check if the folder exists
if [ ! -d "$SOURCE" ]; then
    echo "Error: Folder '$SOURCE' does not exist."
    exit 1
fi

# Create backup directory
mkdir -p "$BACKUP_DIR"

# Create compressed backup
BACKUP_FILE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"

tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"

# Check whether backup was successful
if [ $? -eq 0 ]; then
    SIZE=$(du -h "$BACKUP_FILE" | cut -f1)

    echo "Backup created successfully!"
    echo "Backup file: $BACKUP_FILE"
    echo "Backup size: $SIZE"

    echo "$(date): SUCCESS - $BACKUP_FILE - Size: $SIZE" >> "$BACKUP_DIR/backup.log"
else
    echo "Error: Backup failed."
    echo "$(date): FAILED - $SOURCE" >> "$BACKUP_DIR/backup.log"
    exit 1
fi
