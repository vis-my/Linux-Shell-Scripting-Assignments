#!/bin/bash

LOG_FILE=${1:-application.log}

if [ ! -f "$LOG_FILE" ]
then
    echo "Log file not found"
    exit 1
fi

echo "ERROR COUNT:"
grep -c 'ERROR' "$LOG_FILE"

echo "WARNING COUNT:"
grep -c 'WARNING' "$LOG_FILE"

echo "INFO COUNT:"
grep -c 'INFO' "$LOG_FILE"

echo "TOP 5 ERROR MESSAGES:"

grep 'ERROR' "$LOG_FILE" |
sed 's/.*ERROR[: ]*//' |
sort |
uniq -c |
sort -nr |
head -5
