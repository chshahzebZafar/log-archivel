#!/bin/bash
if [ $# -ne 1 ]; then
    echo "Usage: log-archive <log-directory>"
    exit 1
fi

LOG_DIR="$1"

if [ ! -d "$LOG_DIR" ]; then
    echo "Error: Directory does not exist."
    exit 1
fi

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
ARCHIVE_NAME="logs_archive_${TIMESTAMP}.tar.gz"
ARCHIVE_DIR="$HOME/log_archives"
LOG_FILE="$ARCHIVE_DIR/archive_log.txt"

mkdir -p "$ARCHIVE_DIR"

tar -czf "$ARCHIVE_DIR/$ARCHIVE_NAME" "$LOG_DIR"
echo "[$(date +"%Y-%m-%d %H:%M:%S")] Archived $LOG_DIR -> $ARCHIVE_NAME" >> "$LOG_FILE"
echo "Logs archived successfully!"
echo "Archive: $ARCHIVE_DIR/$ARCHIVE_NAME"
echo "Log file: $LOG_FILE"


can you define each step? 
