#!/bin/bash

SERVICE="nginx"

if [ "$EUID" -ne 0 ]
then
    echo "Run this script as root"
    exit 1
fi

while true
do
    echo "===== SERVICE MENU ====="
    echo "1. Check Service"
    echo "2. Start Service"
    echo "3. Stop Service"
    echo "4. Restart Service"
    echo "5. Exit"

    read -p "Enter choice: " choice

    case "$choice" in
        1)
            systemctl status "$SERVICE" --no-pager
            ;;
        2)
            systemctl start "$SERVICE"
            echo "Start exit code: $?"
            ;;
        3)
            systemctl stop "$SERVICE"
            echo "Stop exit code: $?"
            ;;
        4)
            systemctl restart "$SERVICE"
            echo "Restart exit code: $?"
            ;;
        5)
            echo "Exiting"
            exit 0
            ;;
        *)
            echo "Invalid choice"
            ;;
    esac
done
