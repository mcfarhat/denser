#!/bin/sh

set -xe

# point default .env file
ln -sf "${APP_ENV_FILE_PATH:-"/app/apps/.env"}" /app${TURBO_APP_PATH}/.env

ls -la "/app${TURBO_APP_PATH}/.env"

echo "Contents of /app${TURBO_APP_PATH}/.env"
cat "/app${TURBO_APP_PATH}/.env" || true

echo "Setting environment..."
DIR=$(pwd)
cd ".${TURBO_APP_PATH}"
react-env
cd "$DIR"

echo "Running app..."
exec "$@"
