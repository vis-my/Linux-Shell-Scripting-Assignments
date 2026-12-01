#!/bin/bash

echo "Enter service name:"
read service

if ! systemctl cat "$service" &>/dev/null
then
    echo "Invalid service name"
elif systemctl is-active --quiet "$service"
then
    echo "Service Status: ACTIVE"
else
    echo "Service Status: INACTIVE"
fi
