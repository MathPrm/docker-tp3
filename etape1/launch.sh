#création des containers
docker container run -d --name http -p 8080:80 -v ./config/:/etc/nginx/conf.d -v ./app:/app nginx
docker container run -d --name script -v ./app:/var/www/html php:fpm

#création du network et liaison avec les containers
docker network create netape1
docker network connect netape1 http
docker network connect netape1 script