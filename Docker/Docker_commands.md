### displays installed docker version
docker --version

### displays available docker commands
docker --help   


# image commands

### downloads image from docker hub
docker pull image_name       

###  displays images stored locally
docker images    

### detailed info about image
docker image inspect image_name 

### removes image
docker rmi image_name           

### search for a image
docker search image_name         

# container commands

### creates and starts a container using the image_name
docker run image_name             

### runs a container in background
docker run -d image_name          

###  creates a container with name container_name
docker run -d --name  container_name image_name     

### maps port 8080 on host to port 80 inside 
docker run -d -p 80880:80 image_name               

### list running containers
docker ps                             

### list all containers
docker ps -a      

### stops a container
docker stop container_name    

### starts a stopped container
docker start container_name            

###  restarts a container
docker restart conatiner_name          

###  removes a container
docker rm container_name              

### view container logs 
docker logs conatiner_name             

###  follow live logs
docker logs -f container_name        

### opens bash shell inside the container if installed
docker exec -it container_name bash    

# cleanup commands

###  removes stopped containers
docker container prune               

### removes stopped images
docker image prune                   

### removes unused network
docker network prune                  

# system commands

### display disk usage
docker system df                      

### displays running processes in a container
docker top container_name            

### displays container resource usage
docker stats      

### displays docker events
docker events                         
