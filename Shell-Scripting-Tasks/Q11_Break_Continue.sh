#!/bin/bash

for i in {1..30}
do
    if [ "$i" -eq 25 ]
    then
        break
    fi

    if [ $((i % 3)) -eq 0 ]
    then
        continue
    fi

    echo "$i"
done
