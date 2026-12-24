#!/usr/bin/env bash
# Runs every SQL script in order against a MySQL server.
# Usage: MYSQL_PWD=yourpassword ./scripts/run_all.sh [mysql options, e.g. -h 127.0.0.1 -u root]
set -euo pipefail
cd "$(dirname "$0")/../database"
for f in create_database create_tables insert_records views procedures window_functions queries; do
  echo "=== Running $f.sql"
  mysql "$@" < "$f.sql"
done
