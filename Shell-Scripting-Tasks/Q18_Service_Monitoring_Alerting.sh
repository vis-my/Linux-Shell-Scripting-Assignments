#!/bin/bash

SERVICE=${1:-nginx}
LOG_FILE="service_alert.log"

if systemctl is-active --quiet "$SERVICE"
then
    echo "$SERVICE is running"
else
    MESSAGE="ALERT: $SERVICE is inactive"

    echo "$(date) $MESSAGE" >> "$LOG_FILE"
    echo "$MESSAGE"

    if command -v mail >/dev/null 2>&1
    then
        echo "$MESSAGE" | mail -s "Service Alert" admin@example.com
    fi
fi
