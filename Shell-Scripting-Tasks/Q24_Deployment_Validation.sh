#!/bin/bash

ERRORS=0

if [ -z "$APP_ENV" ]
then
    echo "APP_ENV missing"
    ((ERRORS++))
fi

if [ -z "$APP_PORT" ] ||
   ! [[ "$APP_PORT" =~ ^[0-9]+$ ]] ||
   (( APP_PORT < 1 || APP_PORT > 65535 ))
then
    echo "Invalid APP_PORT"
    ((ERRORS++))
fi

CONFIG="./application.conf"

if [ ! -f "$CONFIG" ] || [ ! -r "$CONFIG" ]
then
    echo "Configuration file missing or unreadable"
    ((ERRORS++))
fi

APP_DIR="./app"

if [ ! -d "$APP_DIR" ] || [ ! -w "$APP_DIR" ]
then
    echo "Application directory missing or not writable"
    ((ERRORS++))
fi

if (( ERRORS > 0 ))
then
    echo "DEPLOYMENT VALIDATION FAILED"
    exit 1
fi

echo "All validations passed"
echo "Deployment can proceed"
