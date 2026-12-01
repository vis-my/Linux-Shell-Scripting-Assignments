#!/bin/bash

HOST=$(hostname)
IP=$(hostname -I | awk '{print $1}')
UPTIME=$(uptime -p)

CPU_IDLE=$(vmstat 1 2 | tail -1 | awk '{print $15}')
CPU=$(awk -v n="$CPU_IDLE" 'BEGIN {printf "%.2f",100-n}')

MEM=$(free | awk '/^Mem:/ {
    printf "%.2f",($3/$2)*100
}')

DISK=$(df -P / | awk 'NR==2 {
    gsub("%","",$5)
    print $5
}')

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

REPORT="server_health.csv"

if [ ! -f "$REPORT" ]
then
    echo "timestamp,hostname,ip,uptime,cpu,memory,disk" > "$REPORT"
fi

echo "\"$TIMESTAMP\",\"$HOST\",\"$IP\",\"$UPTIME\",$CPU,$MEM,$DISK" >> "$REPORT"

echo "Health report saved successfully"
