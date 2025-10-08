#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")"/.. && pwd)"
DIST_DIR="$ROOT_DIR/dist"
PACKAGE_NAME="blue-tier-profit-lab-tiinyhost"
ZIP_PATH="$DIST_DIR/$PACKAGE_NAME.zip"

rm -rf "$DIST_DIR"
mkdir -p "$DIST_DIR/$PACKAGE_NAME"

STAGING_DIR="$DIST_DIR/$PACKAGE_NAME"

cp "$ROOT_DIR/index.html" "$STAGING_DIR/index.html"
cp "$ROOT_DIR/README.md" "$STAGING_DIR/README.md"

( cd "$STAGING_DIR" && zip -qr "$ZIP_PATH" . )

cat <<MSG
Created Tiiny Host package at: $ZIP_PATH
Upload this zip to https://tiiny.host/ to publish.
MSG
