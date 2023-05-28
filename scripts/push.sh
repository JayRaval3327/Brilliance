#!/usr/bin/env bash

# Sends a payload for a push notification to test notifications on devices
# You need to have the push notification certificate to send notifications
# Get the certificate & password for development from Kerr if you want to test this
# Usage ./push.sh DEVICE_TOKEN PATH_TO_CERTIFICATE.PEM CERTIFICATE_PASSWORD PATH_TO_PAYLOAD.JSON

DEVICE_TOKEN=$1
CERTIFICATE=$2
CERT_PASSWORD=$3
PAYLOAD=`cat "$4" | tr -d " \t\n\r"`  

curl -d $PAYLOAD \
    --cert $CERTIFICATE:$CERT_PASSWORD \
    -H "apns-topic: com.lvmh.maisonkit.staging" \
    --http2  "https://api.development.push.apple.com/3/device/$DEVICE_TOKEN" \
    -vvvv
