#!/bin/bash

read -p "Enter filename: " file

if [ -f "$file" ]; then
    echo "File exists."
    echo "File Size:"
    stat -c %s "$file"
    echo "File Permissions:"
    stat -c %A "$file"
else
    echo "File does not exist."
fi
