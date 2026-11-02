#!/usr/bin/env bash
# Full Page Screenshot API – cURL example
# Usage: CAPTUREKIT_API_KEY=your-key bash full_page.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.capturekit.dev/v1/capture" \
  -H "x-api-key: ${CAPTUREKIT_API_KEY}" \
  --data-urlencode url=https://github.com/seaweedfs/seaweedfs \
  --data-urlencode format=png \
  --data-urlencode full_page=true \
  --data-urlencode full_page_scroll=true \
  -o full-page.png

echo "Saved full-page.png"
