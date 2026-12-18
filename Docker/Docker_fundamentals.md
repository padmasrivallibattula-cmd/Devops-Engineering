
# Docker Fundamentals

## 1. What is Docker?

Docker is an open-source platform used to build, package, distribute, and run applications inside containers.

It packages application code and its dependencies into a portable unit called a container.

### Why Docker?
- Consistent application environments.
- Portability across different systems.
- Lightweight compared to virtual machines.
- Faster application deployment.
- Application isolation and scalability.
- Simplified development and testing.

## 2. Docker Architecture

Docker follows a client-server architecture.

### Main Components

1. **Docker Client:** Accepts user commands such as `docker run`.
2. **Docker Daemon:** Manages Docker images, containers, networks, and volumes.
3. **Docker Registry:** Stores and distributes Docker images.
4. **Docker Objects:** Include images, containers, networks, and volumes.

### Docker Engine

Docker Engine is the core technology responsible for building and running containers.

It includes:
- Docker CLI
- Docker Daemon
- Docker REST API

## 3. Docker Components

| Component | Description |
|---|---|
| Docker Engine | Builds and runs containers |
| Docker CLI | Command-line interface to interact with Docker |
| Docker Desktop | Desktop application for managing Docker |
| Docker Hub | Cloud-based image registry |
| Docker Registry | Storage and distribution system for images |

## 4. Docker Images and Containers

### Docker Image

A Docker image is a read-only template used to create containers.

It contains:
- Application code
- Dependencies
- Libraries
- Runtime
- Configuration

### Docker Container

A container is an isolated instance created from a Docker image. It can be running or stopped.

### Differences

| Docker Image | Docker Container |
|---|---|
| Read-only template | Runnable instance |
| Used to create containers | Created from images |
| Usually stored in a registry | Runs on a Docker host |
| Immutable image layers | Has a writable container layer |

## 5. Docker vs Virtual Machines

| Docker Containers | Virtual Machines |
|---|---|
| Share the host OS kernel | Run a guest OS |
| Lightweight | Generally heavier |
| Start quickly | Usually take longer to start |
| Use fewer resources | Use more resources |
| Isolate applications | Provide hardware-level virtualization |

## 6. Docker Workflow

Typical Docker workflow:

1. Developer writes application code.
2. A Dockerfile defines how to package the application.
3. Docker builds an image.
4. The image is stored locally or pushed to a registry.
5. Docker pulls the image when needed.
6. A container is created and runs the application.

Example:

```bash
docker pull nginx
docker images
docker run -d -p 8080:80 nginx
docker ps
```

Open `http://localhost:8080` in your browser to access the Nginx welcome page.

## 7. Important Docker Terminology

| Term | Meaning |
|---|---|
| Image | Template used to create containers |
| Container | Isolated instance of an image |
| Dockerfile | Instructions for building an image |
| Docker Hub | Public cloud-based image registry |
| Registry | Stores and distributes images |
| Volume | Persistent storage for container data |
| Network | Enables communication between containers |
| Docker Daemon | Background service managing Docker objects |
| Docker Compose | Tool for managing multi-container applications |
| Port Mapping | Connects a host port to a container port |

## 8. Basic Docker Commands

```bash
# Check Docker version
docker --version

# Display Docker system information
docker info

# Download an image
docker pull nginx

# List images
docker images

# Run a container
docker run nginx

# Run a container in detached mode with port mapping
docker run -d -p 8080:80 nginx

# List running containers
docker ps

# List all containers
docker ps -a

# Stop a container
docker stop <container_id>

# Remove a stopped container
docker rm <container_id>

# Remove an image
docker rmi <image_name>
```

## Learning Outcomes

After completing Docker Fundamentals, you should understand:

- What Docker is and why it is used.
- Docker architecture and its components.
- Docker images and containers.
- Differences between containers and virtual machines.
- Docker workflow.
- Essential Docker terminology.
- Basic Docker commands.

## Next Module

**02 - Docker Commands**

Learn and practise essential Docker commands for managing images, containers, networks, and volumes.
