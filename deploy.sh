#!/bin/bash
echo "Stopping existing containers..."
docker compose down

echo ""
echo "Building images..."
./build.sh
if [ $? -ne 0 ]; then
    echo "Build failed!"
    exit 1
fi

echo ""
echo "Starting services..."
docker compose up -d

echo ""
echo "Deployment complete!"
echo "Checking status..."
docker compose ps
docker compose logs --tail=20
