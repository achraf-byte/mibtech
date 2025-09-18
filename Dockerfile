FROM php:7.4-apache

# Install essential dependencies in smaller batches
RUN apt-get update && apt-get install -y git curl unzip zip

# Install PHP extensions 
RUN docker-php-ext-install pdo_mysql mysqli

# Enable Apache mod_rewrite
RUN a2enmod rewrite

# Install Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Set working directory
WORKDIR /var/www/html

# Copy Apache configuration
COPY config/apache.conf /etc/apache2/sites-available/000-default.conf

# Copy existing application directory contents
COPY src/ /var/www/html/

# Change ownership of our applications
RUN chown -R www-data:www-data /var/www/html \
    && chmod -R 755 /var/www/html

# Expose port 80
EXPOSE 80

CMD ["apache2-foreground"]