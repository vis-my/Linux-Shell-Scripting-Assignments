#!/bin/bash

LOG_FILE="application.log"
REPORT="daily_log_report.txt"

YESTERDAY=$(date -d "yesterday" '+%Y-%m-%d')

if [ ! -r "$LOG_FILE" ]
then
    echo "Log file not found"
    exit 1
fi

ERRORS=$(grep "$YESTERDAY" "$LOG_FILE" | grep -c 'ERROR')
WARNINGS=$(grep "$YESTERDAY" "$LOG_FILE" | grep -c 'WARNING')

{
    echo "DAILY LOG REPORT"
    echo "Date: $YESTERDAY"
    echo "Errors: $ERRORS"
    echo "Warnings: $WARNINGS"
    echo "Generated: $(date)"
} > "$REPORT"

echo "Daily report generated"
