#!/bin/bash

echo "Enter username:"
read username

if id "$username" &>/dev/null
then
    echo "User exists."
    echo "User ID: $(id -u "$username")"
    echo "Primary Group: $(id -gn "$username")"
else
    echo "User does not exist."
fi
