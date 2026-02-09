@echo off
echo WARNING: You are about to deploy to PRODUCTION.
echo This will use docker-compose.prod.yml
pause

echo Stopping existing containers...
docker compose down

echo.
echo Building images...
docker compose -f docker-compose.yml -f docker-compose.prod.yml build
if %ERRORLEVEL% NEQ 0 (
    echo Build failed!
    exit /b %ERRORLEVEL%
)

echo.
echo Starting services in PRODUCTION mode...
docker compose -f docker-compose.yml -f docker-compose.prod.yml up -d

echo.
echo Deployment complete!
call status.bat
