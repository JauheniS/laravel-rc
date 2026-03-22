FROM ghcr.io/roadrunner-server/roadrunner:2025.1.5 AS roadrunner
FROM composer/composer:latest-bin AS composer
FROM ghcr.io/php/pie:bin AS pie
FROM php:8.5-cli

COPY --from=roadrunner /usr/bin/rr /usr/local/bin/rr

COPY --from=composer /composer /usr/local/bin/composer

COPY --from=pie /pie /usr/bin/pie

RUN apt-get update -yqq && apt-get install -yqq \
    curl \
    file \
    git \
    libfreetype6-dev \
    libjpeg62-turbo-dev \
    libonig-dev \
    libpng-dev \
    libpq-dev \
    libzip-dev \
    zip

# Install igbinary serializer
RUN pie install igbinary/igbinary:3.2.17RC1

# Install the phpredis extension
RUN pie install phpredis/phpredis

RUN docker-php-ext-install zip \
    && docker-php-ext-install bcmath \
    && docker-php-ext-install sockets \
    && docker-php-ext-install mbstring \
    && docker-php-ext-install pdo

# Install PGSQL
RUN docker-php-ext-configure pgsql -with-pgsql=/usr/local/pgsql \
    && docker-php-ext-install pdo_pgsql pgsql

# Install MySQL
RUN docker-php-ext-install pdo_mysql

# Install gd
RUN docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) gd

RUN echo 'memory_limit = 512M' >> /usr/local/etc/php/conf.d/docker-php-memlimit.ini

RUN apt-get clean && rm -rf /var/lib/apt/lists/*

WORKDIR /app/