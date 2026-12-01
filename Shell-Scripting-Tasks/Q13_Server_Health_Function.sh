#!/bin/bash

THRESHOLD=${THRESHOLD:-80}

check_cpu()
{
    cpu=$1

    if ! [[ "$cpu" =~ ^[0-9]+$ ]] || (( cpu > 100 ))
    then
        echo "Invalid CPU value"
        return 2
    fi

    if (( cpu <= THRESHOLD ))
    then
        echo "CPU usage NORMAL"
        return 0
    else
        echo "CPU usage HIGH"
        return 1
    fi
}

check_cpu "$1"
