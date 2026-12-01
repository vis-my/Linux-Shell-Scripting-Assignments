#!/bin/bash

df -P | awk '
NR > 1 {
    usage = $5
    gsub("%", "", usage)

    if (usage > 80) {
        print "WARNING: Mount Point:", $6,
              "Usage:", usage "%"
    }
}'
