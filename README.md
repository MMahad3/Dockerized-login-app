# Dockerized Login App (Node.js + MySQL)

This project demonstrates containerization of a Node.js login application with MySQL using Docker and Docker Compose. It showcases a simple DevOps workflow including infrastructure setup, container management, and local deployment.

---

## Project Overview

- Node.js application for user login and registration.
- MySQL database container for storing user data.
- Both services are fully containerized and communicate internally.

---

## DevOps / Dockerization Steps

1. **Create Dockerfiles**
   - One for the Node.js application.
   - One for MySQL (or use the official MySQL image).

2. **Use Docker Compose**
   - Defined services for `app` and `mysql`.
   - Set up networking between containers.
   - Defined volumes to persist database data.

3. **Start Containers**
   ```bash
   docker-compose up -d
   ```
4. **Verify Setup**
   ```bash
   docker ps
   ```
   **Check MySQL data :**
   ```bash
   docker exec -it <mysql_container_name> mysql -u root -p
   ```
5. **Volume Management**
   - Database data persists across container restarts using Docker volumes
   - Example to remove unused volume:
     ```bash
     docker volume rm <volume_name>
     ```
## Key DevOps Concepts Demonstrated

- **Containerization**: Both app and database are containerized
- **Infrastructure as Code (IaC)**: `docker-compose.yml` defines the app infrastructure
- **Networking**: Internal Docker network connects app and DB containers
- **Persistent Storage**: Docker volumes store MySQL data
- **Detached Mode Deployment**: Containers run in background

## How to Run Locally
1. **Clone the repository**
   ```bash
   git clone https://github.com/MMahad3/Dockerized-login-app.git
   cd Dockerized-login-app
   ```
2. **Start Containers**
   ```bash
   docker-compose up -d
   ```

3. **Access the application**
   - Open your browser at http://localhost:3000 to see the app running

## Notes
- This project focuses on DevOps practices rather than application code
