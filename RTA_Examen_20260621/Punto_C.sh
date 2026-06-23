#!/bin/bash
# Punto C - Docker

cd ~/UTN-FRA_SO_Examenes/202406/docker

docker build -t web1-gonzalez .

docker run -d -p 8080:80 --name web1 web1-gonzalez

docker ps
curl localhost:8080

docker login -u aagustingonzalez
docker tag web1-gonzalez aagustingonzalez/web1-gonzalez
docker push aagustingonzalez/web1-gonzalez

./run.sh
