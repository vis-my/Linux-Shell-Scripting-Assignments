#!/bin/bash

total=$(free -m | awk '/^Mem:/ {print $2}')
used=$(free -m | awk '/^Mem:/ {print $3}')
available=$(free -m | awk '/^Mem:/ {print $7}')

usage=$(awk -v u="$used" -v t="$total" \
'BEGIN {printf "%.2f", (u/t)*100}')

echo "Total Memory: $total MB"
echo "Used Memory: $used MB"
echo "Available Memory: $available MB"
echo "Memory Utilization: $usage%"

if awk -v n="$usage" 'BEGIN {exit !(n>80)}'
then
    echo "WARNING: Memory usage exceeds 80%"
else
    echo "Memory usage NORMAL"
fi
