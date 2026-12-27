FROM wordpress:latest

# phpredis: la caché de WordPress (Redis o Valkey) usa esta extensión en vez de
# la versión en PHP, que es bastante más lenta. Se activa sola al estar instalada.
RUN apt-get update \
 && apt-get upgrade -y \
 && rm -rf /var/lib/apt/lists/* \
 && pecl install redis \
 && docker-php-ext-enable redis \
 && rm -rf /tmp/pear \
 && php -r 'exit(extension_loaded("redis") ? 0 : 1);'
