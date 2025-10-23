docker run -d  --name data  -e MARIADB_RANDOM_ROOT_PASSWORD=yes -v ./create.sql:/docker-entrypoint-initdb.d/create.sql mariadb:latest
docker network create reseau3
docker network connect reseau3 data
docker run --name script -d -v ${pwd}/app:/app php-mysqli
docker network connect reseau3 script
docker container run -d --name http -p 8080:80 -v ./config/:/etc/nginx/conf.d -v ./app:/app nginx
docker network connect reseau3 http
docker restart data script http