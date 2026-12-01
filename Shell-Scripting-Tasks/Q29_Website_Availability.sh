#!/bin/bash

while IFS= read -r URL
do
    [[ -z "$URL" || "$URL" == \#* ]] && continue

    RESULT=$(curl -sS -L \
        --connect-timeout 5 \
        --max-time 15 \
        -o /dev/null \
        -w "%{http_code},%{time_total}" \
        "$URL" 2>/dev/null)

    if [ $? -eq 0 ]
    then
        CODE=${RESULT%,*}
        TIME=${RESULT#*,}

        echo "URL: $URL"
        echo "HTTP Code: $CODE"
        echo "Response Time: $TIME seconds"

        if [[ "$CODE" =~ ^[23][0-9][0-9]$ ]]
        then
            if awk -v t="$TIME" 'BEGIN {exit !(t>3)}'
            then
                echo "STATUS: SLOW"
            else
                echo "STATUS: AVAILABLE"
            fi
        else
            echo "STATUS: UNAVAILABLE"
        fi
    else
        echo "STATUS: UNAVAILABLE"
    fi

done < urls.txt
