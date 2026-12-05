#!/usr/bin/env bash
# Rebuilds a local database from scratch: Supabase shim, every migration in order, then the seed.
# Usage: scripts/db-reset.sh [database]   (default studio_dev)
set -euo pipefail
DB="${1:-studio_dev}"
URL="postgresql://studio:studio@localhost:5432"
cd "$(dirname "$0")/.."
psql "$URL/postgres" -qc "drop database if exists $DB with (force);" -c "create database $DB;"
psql "$URL/$DB" -q -v ON_ERROR_STOP=1 -f supabase/local/000_supabase_shim.sql
for f in supabase/migrations/*.sql; do psql "$URL/$DB" -q -v ON_ERROR_STOP=1 -f "$f"; done
if [ -f supabase/seed.sql ]; then psql "$URL/$DB" -q -v ON_ERROR_STOP=1 -f supabase/seed.sql; fi
echo "reset $DB"
