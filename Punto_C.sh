#!/bin/bash
cd ~/UTN-FRA_SO_Examenes/202411/docker
sed -i 's/Tu-Nombre Tu-Apellido/Joaquin Alsamendi/g' web/index.html
sed -i 's/Tu-Division/111/g' web/index.html

cat << 'DOCKER_EOF' > Dockerfile
FROM nginx:latest
COPY web /usr/share/nginx/html
DOCKER_EOF

docker build -t jjoakossk/web2-alsamendi:latest .
docker push jjoakossk/web2-alsamendi:latest

cat << 'COMPOSE_EOF' > docker-compose.yml
version: '3'

services:
  web:
    image: jjoakossk/web2-alsamendi:latest
    ports:
      - "81:80"
    volumes:
      - ./web/file:/usr/share/nginx/html/file
COMPOSE_EOF

docker compose up -d
