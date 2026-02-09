@echo off
echo Container Status:
docker compose ps
echo.
echo Recent Logs:
docker compose logs --tail=20
