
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

echo "Docker installation command................................."
apt update
apt install docker.io -y

echo "Installing Docker Engine and Compose........................"
sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

echo "Building Docker images....................................."
docker compose build

echo "Starting application containers.............................."
docker compose up -d

echo "Checking container status......................................"
docker compose ps

echo " DEPLOYMENT COMPLETED................................................"

