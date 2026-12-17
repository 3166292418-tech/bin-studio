#!/usr/bin/env bash
set -euo pipefail
rm -rf dist
mkdir -p dist
cat site-b64-*.txt | tr -d '\n' | base64 -d | tar -xz -C dist
