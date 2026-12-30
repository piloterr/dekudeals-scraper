#!/usr/bin/env bash
# Deku Deals Product API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./product.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/dekudeals/product" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.dekudeals.com/items/the-legend-of-zelda-links-awakening
