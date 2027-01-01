#!/usr/bin/env bash
set -euo pipefail

# Replace <YOUR_API_TOKEN> below, or set APIFY_TOKEN before running this script.
TOKEN="<YOUR_API_TOKEN>"
if [ -n "${APIFY_TOKEN:-}" ]; then
  TOKEN="${APIFY_TOKEN:-}"
fi
if [ "$TOKEN" = '<YOUR_API_TOKEN>' ]; then
  echo "Set APIFY_TOKEN or replace <YOUR_API_TOKEN> with your token." >&2
  exit 1
fi

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}" )" && pwd)"
API="https://api.apify.com/v2"

api_get() {
  curl --fail-with-body --silent --show-error \
    -H "Authorization: Bearer $TOKEN" "$API/$1"
}

RUN="$(curl --fail-with-body --silent --show-error --request POST \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  --data-binary "@$DIR/input.json" \
  "$API/acts/flintlike_settee~domain-availability-checker-rdap/runs?maxTotalChargeUsd=0.05&waitForFinish=60")"

RUN_ID="$(jq -r '.data.id' <<< "$RUN")"
echo "Run: https://console.apify.com/actors/runs/$RUN_ID" >&2

while true; do
  STATUS="$(jq -r '.data.status' <<< "$RUN")"
  case "$STATUS" in
    READY|RUNNING|ABORTING|TIMING-OUT)
      RUN="$(api_get "actor-runs/$RUN_ID?waitForFinish=60")"
      ;;
    *)
      break
      ;;
  esac
done

DATASET_ID="$(jq -r '.data.defaultDatasetId' <<< "$RUN")"
api_get "datasets/$DATASET_ID/items?format=json"

if [ "$STATUS" != "SUCCEEDED" ]; then
  echo "Run finished with status $STATUS." >&2
  exit 1
fi
