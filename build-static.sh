#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
DIST_DIR="$ROOT_DIR/dist"

rm -rf "$DIST_DIR"
mkdir -p "$DIST_DIR"

tar -C "$ROOT_DIR" \
  --exclude='./.git' \
  --exclude='./.git/*' \
  --exclude='./dist' \
  --exclude='./build-static.sh' \
  -cf - . | tar -C "$DIST_DIR" -xf -
