#!/bin/bash

REGIONS=("ap-south-1" "us-east-1")

REPORT="unattached_ebs_report.csv"

GP2_RATE=0.10
GP3_RATE=0.08
IO1_RATE=0.125
IO2_RATE=0.125
SC1_RATE=0.015
ST1_RATE=0.045

echo "VolumeID,SizeGB,VolumeType,Region,Created,MonthlyCostUSD" > "$REPORT"

for REGION in "${REGIONS[@]}"
do
    echo "Checking region: $REGION"

    aws ec2 describe-volumes \
        --region "$REGION" \
        --filters Name=status,Values=available \
        --query 'Volumes[].[VolumeId,Size,VolumeType,CreateTime]' \
        --output text |
    while read -r ID SIZE TYPE CREATED
    do
        case "$TYPE" in
            gp2) RATE=$GP2_RATE ;;
            gp3) RATE=$GP3_RATE ;;
            io1) RATE=$IO1_RATE ;;
            io2) RATE=$IO2_RATE ;;
            sc1) RATE=$SC1_RATE ;;
            st1) RATE=$ST1_RATE ;;
            *) RATE=0 ;;
        esac

        COST=$(awk -v s="$SIZE" -v r="$RATE" \
        'BEGIN {printf "%.2f",s*r}')

        echo "$ID,$SIZE,$TYPE,$REGION,$CREATED,$COST" >> "$REPORT"
    done
done

echo "EBS audit completed"
echo "Report: $REPORT"
