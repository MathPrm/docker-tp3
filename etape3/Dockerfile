FROM php:fpm

# Installation de l'extension mysqli
RUN docker-php-ext-install mysqli && docker-php-ext-enable mysqli

WORKDIR /var/www/html

COPY ./app/ /var/www/html/