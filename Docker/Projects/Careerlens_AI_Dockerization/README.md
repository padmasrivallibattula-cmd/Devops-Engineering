
# CareerLens AI – Dockerization

## Project Overview

This project demonstrates the containerization of CareerLens AI, a Python-based resume analyzer and job-matching application, using Docker.

The application was packaged with its Python runtime and required dependencies into a Docker image, allowing it to run consistently in a Docker container.

## Objectives

- Understand Docker images and containers.
- Create a Dockerfile for an existing Python application.
- Build a custom Docker image.
- Run the application inside a Docker container.
- Publish the Docker image to Docker Hub.
- Pull and run the published image.

## Technologies Used

- Docker
- Python 3.11
- Streamlit
- Docker Hub
- Linux-based Python image

## Docker Implementation

### 1. Build the Docker Image

```bash
docker build -t careerlens-ai .
```

### 2. Run the Container

```bash
docker run --name careerlens-container -p 8501:8501 careerlens-ai
```

### 3. Verify the Container

```bash
docker ps
```

### 4. Publish the Image to Docker Hub

```bash
docker tag careerlens-ai padmasrivalli/careerlens-ai:1.0

docker push padmasrivalli/careerlens-ai:1.0
```

### 5. Pull the Published Image

```bash
docker pull padmasrivalli/careerlens-ai:1.0
```

### 6. Run the Pulled Image

```bash
docker run -d --name careerlens-test -p 8502:8501 padmasrivalli/careerlens-ai:1.0
```

Access the application at:

http://localhost:8502

## Docker Hub Repository

[View CareerLens AI Docker Image](https://hub.docker.com/r/padmasrivalli/careerlens-ai)

**Image:** `padmasrivalli/careerlens-ai:1.0`

## Key Learnings

- Created a custom Docker image using a Dockerfile.
- Installed Python dependencies during image building.
- Configured application port mapping.
- Created and managed Docker containers.
- Published and downloaded images using Docker Hub.
- Successfully ran the downloaded image as a container.

## Original Application

[CareerLens AI – GitHub Repository](https://github.com/padmasrivallibattula-cmd/CareerLens_AI)

## Project Status

Successfully containerized, published, pulled, and tested the CareerLens AI application using Docker.
