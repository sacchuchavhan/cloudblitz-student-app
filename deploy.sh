#!/bin/bash

set -e

echo "Starting deployment..."

cd /root/cloudblitz-student-app

if [ ! -f .env ]; then
    echo "ERROR: .env file not found!"
    exit 1
fi

echo "Building Docker images..."
docker compose build

echo "Starting containers..."
docker compose up -d

echo "Checking containers..."
docker compose ps

echo "Deployment completed successfully!"
