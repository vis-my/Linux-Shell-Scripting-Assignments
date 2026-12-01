#!/bin/bash

CPU_THRESHOLD=80
MEM_THRESHOLD=80
DISK_THRESHOLD=80

CPU_IDLE=$(vmstat 1 2 | tail -1 | awk '{print $15}')
CPU=$(awk -v n="$CPU_IDLE" 'BEGIN {printf "%.2f",100-n}')

MEM=$(free | awk '/^Mem:/ {
    printf "%.2f",($3/$2)*100
}')

DISK=$(df -P / | awk 'NR==2 {
    gsub("%","",$5)
    print $5
}')

echo "CPU Usage: $CPU%"
echo "Memory Usage: $MEM%"
echo "Disk Usage: $DISK%"

STATUS="HEALTHY"

for value in "$CPU" "$MEM" "$DISK"
do
    if awk -v n="$value" 'BEGIN {exit !(n>90)}'
    then
        STATUS="CRITICAL"
        break
    elif awk -v n="$value" 'BEGIN {exit !(n>80)}'
    then
        STATUS="WARNING"
    fi
done

echo "Overall Status: $STATUS"
