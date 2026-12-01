#!/bin/bash

URL="https://example.com/api"
MAX_RETRIES=5
DELAY=3

for ((i=1; i<=MAX_RETRIES; i++))
do
    echo "Attempt $i"

    CODE=$(curl -sS -L \
        --connect-timeout 5 \
        --max-time 15 \
        -o response.txt \
        -w "%{http_code}" "$URL")

    RESULT=$?

    if [ "$RESULT" -eq 0 ] && [[ "$CODE" =~ ^2[0-9][0-9]$ ]]
    then
        echo "API SUCCESS"
        cat response.txt
        exit 0
    fi

    echo "API FAILED: $CODE"

    if (( i < MAX_RETRIES ))
    then
        sleep "$DELAY"
    fi
done

echo "API failed after 5 attempts"
exit 1
