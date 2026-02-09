#!/bin/bash
echo "Building Docker images..."
docker compose build
if [ $? -ne 0 ]; then
    echo "Docker build failed!"
    exit 1
fi
echo "Build successful!"
