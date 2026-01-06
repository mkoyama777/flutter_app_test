#!/usr/bin/env bash
set -euo pipefail

docker compose build --no-cache web
docker compose up -d
