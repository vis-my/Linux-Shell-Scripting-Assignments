#!/bin/bash

REACHABLE="reachable.txt"
UNREACHABLE="unreachable.txt"

> "$REACHABLE"
> "$UNREACHABLE"

while IFS= read -r server
do
    [[ -z "$server" || "$server" == \#* ]] && continue

    echo "Checking $server"

    if timeout 10 ssh \
        -o BatchMode=yes \
        -o ConnectTimeout=5 \
        "admin@$server" "exit" </dev/null \
        >/dev/null 2>&1
    then
        echo "$server" >> "$REACHABLE"
        echo "$server REACHABLE"
    else
        echo "$server" >> "$UNREACHABLE"
        echo "$server UNREACHABLE"
    fi

done < servers.txt

echo "Reachable servers: $REACHABLE"
echo "Unreachable servers: $UNREACHABLE"
