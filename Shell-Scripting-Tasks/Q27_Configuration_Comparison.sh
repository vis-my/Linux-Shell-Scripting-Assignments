#!/bin/bash

FILE1=$1
FILE2=$2

if [ $# -ne 2 ] || [ ! -f "$FILE1" ] || [ ! -f "$FILE2" ]
then
    echo "Usage: $0 file1 file2"
    exit 1
fi

REPORT="config_comparison_report.txt"

{
    echo "CONFIGURATION COMPARISON REPORT"

    echo
    echo "ADDED LINES:"
    diff -u "$FILE1" "$FILE2" |
    grep '^+' | grep -v '^+++' || true

    echo
    echo "REMOVED LINES:"
    diff -u "$FILE1" "$FILE2" |
    grep '^-' | grep -v '^---' || true

    echo
    echo "COMPLETE DIFFERENCE:"
    diff -u "$FILE1" "$FILE2" || true

} > "$REPORT"

echo "Report generated: $REPORT"
