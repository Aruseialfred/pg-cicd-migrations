#!/usr/bin/env bash
set -euo pipefail

: "${DATABASE_URL:?Set DATABASE_URL before running migrations}"

psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -c "
CREATE TABLE IF NOT EXISTS schema_migrations (
    filename VARCHAR(255) PRIMARY KEY,
    applied_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
"

for file in migrations/*.sql; do
    fname=$(basename "$file")
    applied=$(psql "$DATABASE_URL" -tAc "SELECT 1 FROM schema_migrations WHERE filename = '$fname';")

    if [[ "$applied" == "1" ]]; then
        echo "Skipping already applied migration: $fname"
    else
        echo "Applying migration: $fname"
        psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -f "$file"
        psql "$DATABASE_URL" -v ON_ERROR_STOP=1 -c "INSERT INTO schema_migrations (filename) VALUES ('$fname');"
    fi
done
