@echo off
echo Stopping existing containers...
docker compose down

echo.
echo Building images...
call build.bat
if %ERRORLEVEL% NEQ 0 (
    echo Build failed!
    exit /b %ERRORLEVEL%
)

echo.
echo Starting services...
docker compose up -d

echo.
echo Deployment complete!
echo Checking status...
call status.bat
