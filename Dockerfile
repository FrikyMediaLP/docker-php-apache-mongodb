FROM php:8.6-apache

# Install dependencies, ImageMagick, PHP extensions
RUN --mount=type=bind,from=ghcr.io/php/pie:bin,source=/pie,target=/usr/local/bin/pie \
    apt-get update && apt-get install -y \
        mariadb-client \
        libssl-dev \
        libicu-dev \
        libonig-dev \
        ffmpeg \
        imagemagick \
        unzip \
        --no-install-recommends \
    && docker-php-ext-install pdo pdo_mysql intl mbstring \
    && pie install --no-interaction --no-cache mongodb/mongodb-extension
