#!/bin/bash

echo "===== SERVER REPORT =====" > report.txt
echo "Date       : $(date '+%d-%m-%Y')" >> report.txt
echo "Time       : $(date '+%H:%M:%S')" >> report.txt
echo "OS         : $(cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"')" >> report.txt
echo "User       : $(whoami)" >> report.txt
echo "Disk Usage :" >> report.txt
df -h / >> report.txt
echo "" >> report.txt
echo "Uptime     : $(uptime -p)" >> report.txt
====================================================================
echo "Report generated in report.txt"
