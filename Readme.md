# Cloud Blitz Student App

A full-stack Student Management Application built using React, Spring Boot, SQLite, and Docker.

## 1. Project Overview

Cloud Blitz Student App is a web-based application that allows users to register and manage student records.

### Technologies Used

- **Frontend:** React, Vite, Nginx
- **Backend:** Java 17, Spring Boot 3.3.5
- **Database:** SQLite
- **Containerization:** Docker, Docker Compose
- **Cloud Platform:** AWS EC2
- **Deployment:** Automated Bash Script

## 2. Project Architecture

The application uses a three-component architecture:

1. React frontend served through Nginx.
2. Spring Boot backend handles application APIs.
3. SQLite stores student records locally.

Docker Compose manages the frontend and backend containers.

## 3. Database Configuration

This project uses SQLite instead of an external database server.

- Database file: `/data/student.db`
- Database type: SQLite
- Hibernate automatically creates and updates tables.
- Docker named volume `student-data` stores database data persistently.

The database is created automatically when the backend starts. No manual database installation or creation is required.

**Important:** Do not use `docker compose down -v` unless you intentionally want to delete the database volume and its stored records.

## 4. AWS EC2 Deployment

### Step 1: Clone Repository

```bash
git clone https://github.com/sacchuchavhan/cloudblitz-student-app.git

cd cloudblitz-student-app
```

### Step 2: Give Execute Permission

```bash
chmod +x deploy.sh
```

### Step 3: Run Automated Deployment

```bash
./deploy.sh
```

The deployment script automatically:

- Detects the EC2 Public IP.
- Installs Docker and Docker Compose.
- Starts the Docker service.
- Builds frontend and backend Docker images.
- Starts application containers.
- Displays container status and application URLs.

### Step 4: Access Application

Open the EC2 Public IP in your browser:

```text
http://YOUR_EC2_PUBLIC_IP
```

Backend URL:

```text
http://YOUR_EC2_PUBLIC_IP:8080
```

## 5. Docker Commands

Check running containers:

```bash
docker compose ps
```

View backend logs:

```bash
docker compose logs backend
```

View frontend logs:

```bash
docker compose logs frontend
```

Restart application:

```bash
docker compose restart
```

Stop containers:

```bash
docker compose down
```

**Note:** `docker compose down` does not delete the named SQLite volume. Student records remain stored.

## 6. Student Application Screenshots

### 1. Student Registration Page

![Student Registration Page](./assets/Screenshot%202026-12-14%20182654.png)

### 2. Student Management Dashboard

![Student Management Dashboard](./assets/Screenshot%202026-12-14%20182810.png)

### 3. Student Records Page

![Student Records Page](./assets/Screenshot%202026-12-14%20182838.png)

