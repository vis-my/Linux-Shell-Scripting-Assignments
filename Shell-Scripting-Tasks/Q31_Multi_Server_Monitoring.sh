#!/bin/bash

REPORT="multi_server_health.csv"

echo "hostname,cpu,memory,disk,uptime,status" > "$REPORT"

while IFS= read -r SERVER
do
    [[ -z "$SERVER" || "$SERVER" == \#* ]] && continue

    echo "Checking $SERVER"

    RESULT=$(timeout 20 ssh \
        -o BatchMode=yes \
        -o ConnectTimeout=5 \
        "admin@$SERVER" '
        CPU=$(vmstat 1 2 | tail -1 | awk "{print 100-\$15}")
        MEM=$(free | awk "/^Mem:/ {printf \"%.2f\",\$3/\$2*100}")
        DISK=$(df -P / | awk "NR==2 {gsub(/%/, \"\", \$5); print \$5}")
        UPTIME=$(uptime -p)

        echo "$CPU,$MEM,$DISK,$UPTIME"
        ' 2>/dev/null)

    if [ $? -eq 0 ] && [ -n "$RESULT" ]
    then
        IFS=, read -r CPU MEM DISK UPTIME <<< "$RESULT"

        STATUS="HEALTHY"

        if awk -v c="$CPU" -v m="$MEM" -v d="$DISK" \
            'BEGIN {exit !(c>90 || m>90 || d>90)}'
        then
            STATUS="CRITICAL"
        elif awk -v c="$CPU" -v m="$MEM" -v d="$DISK" \
            'BEGIN {exit !(c>80 || m>80 || d>80)}'
        then
            STATUS="WARNING"
        fi

        echo "$SERVER,$CPU,$MEM,$DISK,\"$UPTIME\",$STATUS" >> "$REPORT"
    else
        echo "$SERVER,,,,,UNREACHABLE" >> "$REPORT"
    fi

done < servers.txt

echo "Consolidated health report generated"
