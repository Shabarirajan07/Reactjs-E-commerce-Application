#!/bin/bash
set -euo pipefail

echo "Deploying React E-commerce application..."

docker compose up -d --build

echo "Waiting for application health check..."
sleep 5

if curl -fsS http://localhost/ > /dev/null; then
    echo "Deployment successful!"
    echo "Application: http://localhost"
else
    echo "Deployment failed: Application health check unsuccessful."
    exit 1
fi
