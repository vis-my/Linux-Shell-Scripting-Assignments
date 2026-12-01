#!/bin/bash

SOURCE=$1
DEST=$2

if [ $# -ne 2 ] || [ ! -d "$SOURCE" ]
then
    echo "Usage: $0 source_directory backup_destination"
    exit 1
fi

mkdir -p "$DEST" || exit 1

TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
NAME=$(basename "$SOURCE")

ARCHIVE="$DEST/${NAME}_${TIMESTAMP}.tar.gz"

tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE")" "$NAME"

if [ $? -eq 0 ] && tar -tzf "$ARCHIVE" >/dev/null
then
    echo "Backup created successfully"
    echo "$ARCHIVE"
else
    echo "Backup failed"
    exit 1
fi
