#!/bin/bash

if [ $# -ne 2 ]
then
    echo "Usage: $0 <username> <environment>"
    exit 1
fi

username=$1
environment=$2

echo "Username: $username"
echo "Environment: $environment"
