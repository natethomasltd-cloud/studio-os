#!/usr/bin/env bash
# Resets the dev database, then runs the browser walkthrough against a running dev server.
set -euo pipefail
cd "$(dirname "$0")/.."
scripts/db-reset.sh studio_dev >/dev/null
node tests/e2e/walkthrough.mjs "${1:-http://localhost:3100}" "${2:-/tmp/sos-shots}"
