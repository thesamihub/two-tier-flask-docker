# Two-Tier Flask Application with Docker

A simple two-tier web application built using **Flask** and **MySQL**, fully containerized with **Docker**, orchestrated using **Docker Compose**, and served through an **Nginx reverse proxy**.

---

## 🚀 Tech Stack

- Python (Flask)
- MySQL
- Docker
- Docker Compose
- Nginx
- AWS EC2

---

## 🏗️ Architecture

```
        User
          │
          ▼
   Nginx Container
          │
          ▼
 Flask Backend Container
          │
     Docker Network
          │
          ▼
   MySQL Container
          │
          ▼
 Docker Volume (Persistent Storage)
```

---

## ✨ Features

- Flask web application
- MySQL database
- Multi-stage Docker build
- Docker Compose orchestration
- Nginx reverse proxy
- Persistent MySQL storage using Docker Volumes
- Container communication using Docker Network
- Environment variable configuration
- Automatic container restart using `restart: unless-stopped`

---

## 📂 Project Structure

```
.
├── Dockerfile
├── docker-compose.yml
├── nginx.conf
├── app.py
├── requirements.txt
├── message.sql
├── templates/
├── eks-manifests/
└── README.md
```

---

## ▶️ Running the Project

### Clone the repository

```bash
git clone https://github.com/<your-username>/<repository>.git
cd <repository>
```

### Build and start the containers

```bash
docker compose up --build -d
```

### Check running containers

```bash
docker compose ps
```

### View logs

```bash
docker compose logs
```

### Stop the application

```bash
docker compose down
```

---

## 🐳 Docker Concepts Used

- Docker Images
- Docker Containers
- Dockerfile
- Multi-stage Docker Builds
- Docker Compose
- Docker Networks
- Docker Volumes
- Environment Variables
- Port Mapping
- Nginx Reverse Proxy
- Restart Policies

---

## 📚 Learning Outcomes

Through this project I learned how to:

- Containerize a Flask application.
- Create a multi-stage Dockerfile to optimize image size.
- Connect multiple containers using Docker Compose.
- Configure an Nginx reverse proxy.
- Persist MySQL data using Docker Volumes.
- Use Docker Networks for inter-container communication.
- Configure applications using environment variables.
- Deploy and run a two-tier application on an AWS EC2 instance.

---

## 🔮 Future Improvements

- Add Docker Health Checks
- Deploy to Kubernetes (Amazon EKS)
- Implement CI/CD using Jenkins or GitHub Actions
- Push Docker images to Docker Hub automatically
- Store secrets using AWS Secrets Manager
- Add monitoring with Prometheus and Grafana
- Enable HTTPS with Let's Encrypt
- Deploy using Helm Charts
