docker --version                   ==> displays installed docker version

docker --help                      ==> displays available docker commands

### image commands

docker pull image_name           ==> downloads image from docker hub

docker images                    ==> displays images stored locally

docker image inspect image_name  ==> detailed info about image

docker rmi image_name            ==> removes image

docker search image_name         ==> search for a image

## container commands

docker run image_name             ==> creates and starts a container using the image_name

docker run -d image_name          ==> runs a container in background

docker run -d --name  container_name image_name     ==> creates a container with name container_name

docker run -d -p 80880:80 image_name                ==> maps port 8080 on host to port 80 inside container

docker ps                              ==> list running containers

docker ps -a                           ==>  list all containers

docker stop container_name             ==>  stops a container

docker start container_name            ==> starts a stopped container

docker restart conatiner_name          ==> restarts a container

docker rm container_name               ==> removes a container

docker logs conatiner_name             ==> view container logs 

docker logs -f container_name          ==>  fallow live logs

docker exec -it container_name bash    ==>  opens bash shell inside the container if installed

## cleanup commands

docker container prune                ==> removes stopped containers

docker image prune                    ==>  removes stopped images

docker network prune                  ==>  removes unused network

## system commands

docker system df                      ==>  display disk usage

docker top container_name             ==>  displays running processes in a container

docker stats                          ==> displays container resource usage

docker events                         == > displays docker events
