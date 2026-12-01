#!/bin/bash

servers=("server1" "server2" "server3" "server4" "server5")

for index in "${!servers[@]}"
do
    echo "Index: $index Server: ${servers[$index]}"
donei
