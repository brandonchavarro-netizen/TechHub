FROM php:8.3-apache
RUN apt-get update && apt-get install -y libpq-dev libcurl4-openssl-dev && docker-php-ext-install pdo_pgsql curl
COPY public/ /var/www/html/
