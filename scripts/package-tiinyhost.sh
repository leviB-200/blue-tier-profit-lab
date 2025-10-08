#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")"/.. && pwd)"
DIST_DIR="$ROOT_DIR/dist"
PACKAGE_NAME="blue-tier-profit-lab-tiinyhost"
ZIP_PATH="$DIST_DIR/$PACKAGE_NAME.zip"

rm -rf "$DIST_DIR"
mkdir -p "$DIST_DIR/$PACKAGE_NAME"

cp "$ROOT_DIR/index.html" "$DIST_DIR/$PACKAGE_NAME/index.html"
cp "$ROOT_DIR/README.md" "$DIST_DIR/$PACKAGE_NAME/README.md"

( cd "$DIST_DIR" && zip -qr "$ZIP_PATH" "$PACKAGE_NAME" )

cat <<MSG
Created Tiiny Host package at: $ZIP_PATH
Upload this zip to https://tiiny.host/ to publish.
MSG
