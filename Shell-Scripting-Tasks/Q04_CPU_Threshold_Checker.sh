#!/bin/bash

echo "Enter CPU utilization:"
read cpu

if ! [[ "$cpu" =~ ^[0-9]+$ ]] || (( cpu > 100 ))
then
    echo "Invalid CPU percentage"
elif (( cpu < 70 ))
then
    echo "NORMAL"
elif (( cpu <= 85 ))
then
    echo "WARNING"
else
    echo "CRITICAL"
fi
