ARG PHP_TAG
FROM php:${PHP_TAG}

# Set working directory
WORKDIR /var/www/html

# Install system packages for PHP extensions
RUN apt-get update && \
    apt-get install -y \
        libavif-dev \
        libfreetype6-dev \
        libicu-dev \
        libjpeg-dev \
        libmagickwand-dev \
        libpng-dev \
        libwebp-dev \
        libzip-dev \
    --no-install-recommends

# Configure and install PHP extensions
# https://make.wordpress.org/hosting/handbook/handbook/server-environment/#php-extensions
RUN docker-php-ext-configure gd \
        --with-avif \
        --with-freetype \
        --with-jpeg \
        --with-webp && \
    docker-php-ext-install \
        bcmath \
        exif \
        gd \
        intl \
        mysqli \
        zip

# Install PECL extensions
RUN pecl install \
        imagick-3.8.0 && \
    docker-php-ext-enable \
        imagick

# Install required packages for Composer
RUN apt-get update && \
    apt-get install -y \
        curl \
        git \
        gosu \
        unzip \
    --no-install-recommends

# Install and configure Composer
RUN curl -sS https://getcomposer.org/installer | php -- \
        --filename=composer.phar \
        --install-dir=/usr/local/bin && \
    composer.phar clear-cache

ENV COMPOSER_HOME=/tmp/.composer
COPY ./bin/composer.sh /usr/local/bin/composer

# Entrypoint
COPY ./bin/docker-entrypoint.sh /usr/local/bin/docker-entrypoint
ENTRYPOINT ["docker-entrypoint"]

CMD ["php-fpm"]
