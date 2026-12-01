#!/bin/bash

DIR=${1:-.}
REPORT="old_files_report.txt"

if [ ! -d "$DIR" ]
then
    echo "Directory does not exist"
    exit 1
fi

echo "OLD FILE REPORT" > "$REPORT"

find "$DIR" -type f -mtime +7 \
-printf '%p | Size: %s bytes | Modified: %TY-%Tm-%Td\n' \
>> "$REPORT"

cat "$REPORT"
