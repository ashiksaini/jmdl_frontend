#!/bin/bash
# Usage: ./set_env.sh <app> <flavor>

APP=$1
FLAVOR=$2

if [ -z "$APP" ] || [ -z "$FLAVOR" ]; then
  echo "Usage: ./set_env.sh <app> <flavor>"
  exit 1
fi

SOURCE="packages/env_config/lib/env/$APP/.env.$FLAVOR"
DEST="packages/env_config/lib/.env"

if [ ! -f "$SOURCE" ]; then
  echo "Env file not found: $SOURCE"
  exit 1
fi

cp "$SOURCE" "$DEST"
echo "Copied $SOURCE -> $DEST"
