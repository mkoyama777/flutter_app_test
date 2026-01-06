@echo off
setlocal

echo "[1/5] Build & Up containers..."
docker compose up -d --build
if errorlevel 1 goto :err



echo "[4/5] Show status..."
docker compose ps

echo "[5/5] Show web logs (tail)..."
docker compose logs --tail=50 web

echo.
echo DONE. Open: http://localhost
echo DB: host=127.0.0.1 port=3306 user=laravel pass=laravelpass db=laravel
exit /b 0

:err
echo FAILED.
docker compose ps -a
docker compose logs --tail=200 web
exit /b 1
