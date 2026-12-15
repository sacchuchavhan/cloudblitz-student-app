
#!/bin/bash

set -e

echo "<<<<<<<<<<<<<<CLOUD BLITZ STUDENT APP DEPLOYMENT>>>>>>>>>>>>>>>>>"

cd "$(dirname "$0")"

echo "Checking environment configuration.........................."

echo "Detecting EC2 Public IP................................."

EC2_PUBLIC_IP=$(curl -fsS https://checkip.amazonaws.com)

if [ -z "$EC2_PUBLIC_IP" ]; then
    echo "ERROR: Unable to detect Public IP"
    exit 1
fi

export EC2_PUBLIC_IP

echo "Public IP: $EC2_PUBLIC_IP"

echo "Installing Docker and Docker Compose...................."
sudo apt update
sudo apt install -y docker.io docker-compose-v2

echo "Starting Docker service................................."
sudo systemctl enable docker
sudo systemctl start docker

echo "Checking Docker versions................................"
docker --version
docker compose version

echo "Building Docker images....................................."
docker compose build

echo "Starting application containers.............................."
docker compose up -d

echo "Checking container status......................................"
docker compose ps

echo "Application URL: http://${EC2_PUBLIC_IP}"
echo "Backend URL: http://${EC2_PUBLIC_IP}:8080"
echo "Database: SQLite"

echo " DEPLOYMENT COMPLETED................................................"

