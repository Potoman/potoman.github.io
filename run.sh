#!/usr/bin/env bash
# Serve the site locally with Hugo in Docker: http://localhost:1313/
set -euo pipefail

cd "$(dirname "$0")"

docker run --rm -it \
  -v "$PWD":/project -w /project \
  -u "$(id -u):$(id -g)" \
  -p 1313:1313 \
  ghcr.io/gohugoio/hugo:v0.164.0 \
  server -D --bind 0.0.0.0 "$@"
