#!/bin/sh
set -e

# Wait for PostgreSQL to be ready
until PGPASSWORD=$PASSWORD psql -h $HOST -U $USER -d postgres -c "SELECT 1"; do
  echo "PostgreSQL is unavailable - sleeping"
  sleep 2
done

echo "PostgreSQL is up - executing migrations"

# Run SQL migrations
PGPASSWORD=$PASSWORD psql -h $HOST -U $USER -d postgres -c "CREATE DATABASE $DATABASE WITH OWNER $USER;" || echo "Database may already exist"
PGPASSWORD=$PASSWORD psql -h $HOST -U $USER -d $DATABASE -f /app/database.sql 