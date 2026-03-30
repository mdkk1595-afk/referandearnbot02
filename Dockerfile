FROM php:8.2-apache

# Enable Apache mod_rewrite for clean URLs
RUN a2enmod rewrite

# Set working directory
WORKDIR /var/www/html

# Copy application files
COPY . /var/www/html/

# Set proper permissions for data files
RUN chown -R www-data:www-data /var/www/html && \
    chmod 755 /var/www/html && \
    touch users.json error.log && \
    chmod 666 users.json error.log

# Expose port 80
EXPOSE 80