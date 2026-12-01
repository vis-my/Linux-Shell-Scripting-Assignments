#!/bin/bash

DOMAIN=$1

if [ -z "$DOMAIN" ]
then
    echo "Usage: $0 domain"
    exit 1
fi

EXPIRY=$(timeout 15 openssl s_client \
-connect "$DOMAIN:443" \
-servername "$DOMAIN" </dev/null 2>/dev/null |
openssl x509 -noout -enddate 2>/dev/null |
cut -d= -f2)

if [ -z "$EXPIRY" ]
then
    echo "Unable to retrieve certificate"
    exit 1
fi

EXPIRY_SECONDS=$(date -d "$EXPIRY" +%s)
CURRENT_SECONDS=$(date +%s)

DAYS=$(( (EXPIRY_SECONDS-CURRENT_SECONDS)/86400 ))

echo "Domain: $DOMAIN"
echo "Expiry Date: $EXPIRY"
echo "Remaining Days: $DAYS"

if (( DAYS <= 30 ))
then
    echo "WARNING: Certificate expires within 30 days"
else
    echo "Certificate is valid"

