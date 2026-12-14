#!/usr/bin/env bash
# Virgin Voyages Sailing API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./sailing.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/virginvoyages/sailing" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=4NKW
