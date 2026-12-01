#!/bin/bash

REGIONS=("ap-south-1" "us-east-1" "ap-southeast-1")

REPORT="ec2_inventory.csv"

echo "InstanceID,Name,InstanceType,State,AvailabilityZone,Region" > "$REPORT"

for REGION in "${REGIONS[@]}"
do
    echo "Checking region: $REGION"

    aws ec2 describe-instances \
        --region "$REGION" \
        --query 'Reservations[].Instances[].[InstanceId,Tags[?Key==`Name`]|[0].Value,InstanceType,State.Name,Placement.AvailabilityZone]' \
        --output text |
    while IFS=$'\t' read -r ID NAME TYPE STATE AZ
    do
        [ -z "$ID" ] && continue

        printf '"%s","%s","%s","%s","%s","%s"\n' \
        "$ID" "$NAME" "$TYPE" "$STATE" "$AZ" "$REGION" >> "$REPORT"
    done
done

echo "EC2 inventory completed"
echo "Report: $REPORT"
