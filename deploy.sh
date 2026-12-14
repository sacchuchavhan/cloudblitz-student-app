
#!/bin/bash

set -e

echo "<<<<<<<<<<<<<<CLOUD BLITZ STUDENT APP DEPLOYMENT>>>>>>>>>>>>>>>>>"

cd "$(dirname "$0")"

echo "Checking environment configuration.........................."

if [ ! -f .env ]; then
    echo ".env file not found!"
    read -rsp "Enter your RDS database password: " DB_PASSWORD
    echo

    if [ -z "$DB_PASSWORD" ]; then
        echo "ERROR: Password cannot be empty!"
        exit 1
    fi

    printf 'DB_PASSWORD=%s\n' "$DB_PASSWORD" > .env
    chmod 600 .env
    unset DB_PASSWORD

    echo ".env file created successfully........................."
fi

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

echo " DEPLOYMENT COMPLETED................................................"

