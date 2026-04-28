#!/usr/bin/env bash

URL="https://cable.ayra.ch/makemkv/api.php?json"
UA="makemkv-key-fetcher/1.0 (Linux; bash)"

DATA=$(curl -fsSL \
  -A "$UA" \
  -H "Accept: application/json" \
  "$URL") || {
    echo "Failed to fetch data"
    exit 1
}

# ensure jq exists
command -v jq >/dev/null || {
    echo "jq is required"
    exit 1
}

KEY=$(echo "$DATA" | jq -r '.key')
EXPIRY=$(echo "$DATA" | jq -r '.keydate')
CACHE_UNTIL=$(echo "$DATA" | jq -r '.cache')

echo "Key: $KEY"
echo "Expires at: $(date -d "@$EXPIRY")"
echo "Next check after: $(date -d "@$CACHE_UNTIL")"
