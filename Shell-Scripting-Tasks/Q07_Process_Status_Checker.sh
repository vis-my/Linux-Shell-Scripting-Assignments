#!/bin/bash

echo "Enter process name:"
read process

pids=$(pgrep -x "$process")

if [ -n "$pids" ]
then
    echo "PROCESS IS RUNNING"
    echo "PID: $pids"
else
    echo "PROCESS NOT RUNNING"
fi
