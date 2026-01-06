#!/usr/bin/env bash
set -euo pipefail

err() {
  echo "FAILED." >&2
  docker compose ps -a || true
  docker compose logs --tail=200 web || true
  exit 1
}

echo "[1/5] Build & Up containers..."
docker compose up -d --build || err

# [2/5] (empty in original setup.bat)

# [3/5] (empty in original setup.bat)

echo "[4/5] Show status..."
docker compose ps

echo "[5/5] Show web logs (tail)..."
docker compose logs --tail=50 web

echo
echo "DONE. Open: http://localhost"
echo "DB: host=127.0.0.1 port=3306 user=laravel pass=laravelpass db=laravel"
