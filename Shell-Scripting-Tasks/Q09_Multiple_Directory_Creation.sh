#!/bin/bash

directories=("development" "testing" "staging" "production")

for dir in "${directories[@]}"
do
    mkdir -p "$dir"
    echo "$dir directory created"
done

echo "Verifying directories"

for dir in "${directories[@]}"
do
    if [ -d "$dir" ]
    then
        echo "$dir - CREATED SUCCESSFULLY"
    else
        echo "$dir - FAILED"
    fi
done
