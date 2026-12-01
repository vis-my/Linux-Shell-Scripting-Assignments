#!/bin/bash

echo "Enter directory path:"
read dir

if [ -d "$dir" ]
then
    echo "Directory already exists."
else
    mkdir -p "$dir"

    if [ $? -eq 0 ]
    then
        echo "Directory created successfully."
    else
        echo "Directory creation failed."
    fi
fi
