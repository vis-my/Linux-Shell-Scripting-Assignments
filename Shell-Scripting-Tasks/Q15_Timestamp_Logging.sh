#!/bin/bash

LOG_FILE="application.log"

log_event()
{
    level=$1
    message=$2

    echo "$(date '+%Y-%m-%d %H:%M:%S') [$level] $message" >> "$LOG_FILE"
}

log_event INFO "Application started"
log_event INFO "Database connected"
log_event WARNING "High memory usage"
log_event ERROR "Application error"
log_event INFO "Application stopped"

echo "Log file created successfully"
cat "$LOG_FILE"
