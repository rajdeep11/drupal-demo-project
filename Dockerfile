FROM php:8.2-apache AS base

# Install PHP extensions required by Drupal
RUN apt-get update && apt-get install -y \
    git \
    curl \
    libpng-dev \
    libonig-dev \
    libxml2-dev \
    libzip-dev \
    zip \
    unzip \
    && docker-php-ext-install pdo_mysql mbstring exif pcntl bcmath gd \
    && rm -rf /var/lib/apt/lists/*

# Enable Apache mod_rewrite
RUN a2enmod rewrite

# Copy composer from official image
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html

# Copy only composer files first (cache layer)
COPY composer.json composer.lock ./

# Install deps (skip scripts first)
RUN composer install --no-dev --optimize-autoloader --no-scripts

# Install Drush globally
RUN composer global require drush/drush
ENV PATH="${PATH}:/root/.composer/vendor/bin"

# Copy the rest of the project
COPY . .

# Apache docroot for Drupal (if your root is web/)
ENV APACHE_DOCUMENT_ROOT=/var/www/html/web
RUN sed -ri -e 's!/var/www/html!${APACHE_DOCUMENT_ROOT}!g' /etc/apache2/sites-available/*.conf \
    && sed -ri -e 's!/var/www/!${APACHE_DOCUMENT_ROOT}!g' /etc/apache2/apache2.conf /etc/apache2/conf-available/*.conf

# RUN chown -R www-data:www-data /var/www/html
COPY --chown=www-data:www-data . /var/www/html

EXPOSE 80
CMD ["apache2-foreground"]
