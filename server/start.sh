#!/bin/sh
set -e

# Run database setup and migrations
/app/setup-db.sh

# Start the application
echo "Starting application..."
npm run start 