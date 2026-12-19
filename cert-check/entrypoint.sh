#!/bin/sh
set -eu

CERT="/etc/letsencrypt/live/$DOMAIN/fullchain.pem"
KEY="/etc/letsencrypt/live/$DOMAIN/privkey.pem"

i=1
while [ "$i" -le "$RETRIES" ]; do
    if [ -s "$CERT" ] && [ -s "$KEY" ]; then
        echo "Mail TLS certificate found."
        exit 0
    fi

    echo "Waiting for mail TLS certificate ($i/$RETRIES)..."
    sleep 5
    i=$((i + 1))
done

echo "Mail TLS certificate not found after $RETRIES attempts."
exit 1
