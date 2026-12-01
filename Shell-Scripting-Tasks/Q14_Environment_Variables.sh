#!/bin/bash

APP_ENV=${APP_ENV:-}
APP_PORT=${APP_PORT:-8080}

case "$APP_ENV" in
    dev|qa|prod)
        echo "Environment: $APP_ENV"
        ;;
    *)
        echo "Invalid APP_ENV"
        exit 1
        ;;
esac

if ! [[ "$APP_PORT" =~ ^[0-9]+$ ]] ||
   (( APP_PORT < 1 || APP_PORT > 65535 ))
then
    echo "Invalid port"
    exit 1
fi

echo "Application Port: $APP_PORT"
