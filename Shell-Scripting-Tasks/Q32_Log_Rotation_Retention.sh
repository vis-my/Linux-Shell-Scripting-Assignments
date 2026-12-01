#!/bin/bash

LOG_DIR="./logs"
ARCHIVE_DIR="./archive"

RETENTION_DAYS=30
DRY_RUN=${DRY_RUN:-true}

mkdir -p "$ARCHIVE_DIR" || exit 1

for FILE in "$LOG_DIR"/*.log.1
do
    [ -f "$FILE" ] || continue

    NAME=$(basename "$FILE")
    ARCHIVE="$ARCHIVE_DIR/${NAME}_$(date +%Y%m%d).gz"

    if [ "$DRY_RUN" = "true" ]
    then
        echo "DRY RUN: Would archive $FILE"
    else
        if gzip -c -- "$FILE" > "$ARCHIVE" &&
           gzip -t "$ARCHIVE"
        then
            rm -- "$FILE"
            echo "Archived successfully: $FILE"
        else
            echo "Archive failed: $FILE"
        fi
    fi
done

if [ "$DRY_RUN" = "true" ]
then
    find "$ARCHIVE_DIR" -type f -name '*.gz' \
        -mtime +"$RETENTION_DAYS" -print
else
    find "$ARCHIVE_DIR" -type f -name '*.gz' \
        -mtime +"$RETENTION_DAYS" -delete
fi

echo "Log rotation completed"
