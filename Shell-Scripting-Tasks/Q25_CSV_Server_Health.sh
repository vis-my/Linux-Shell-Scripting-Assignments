#!/bin/bash

INPUT="servers.csv"
REPORT="unhealthy_servers.csv"

CPU_THRESHOLD=80
MEM_THRESHOLD=80
DISK_THRESHOLD=80

echo "hostname,cpu,memory,disk" > "$REPORT"

while IFS=, read -r hostname cpu memory disk
do
    [ "$hostname" = "hostname" ] && continue

    if awk -v c="$cpu" -v m="$memory" -v d="$disk" \
       -v ct="$CPU_THRESHOLD" -v mt="$MEM_THRESHOLD" -v dt="$DISK_THRESHOLD" \
       'BEGIN {exit !(c>ct || m>mt || d>dt)}'
    then
        echo "$hostname,$cpu,$memory,$disk" >> "$REPORT"
    fi

done < "$INPUT"

echo "Unhealthy server report generated"
cat "$REPORT"
