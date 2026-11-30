#!/bin/bash
set -euo pipefail

URL="${1:-http://localhost}"

echo "Checking application: ${URL}"

if curl -fsS --max-time 5 "${URL}/" > /dev/null; then
    echo "STATUS: HEALTHY"
    exit 0
else
    echo "STATUS: DOWN"
    exit 1
fi
