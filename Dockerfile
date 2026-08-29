# Use an official PHP image with Apache pre-installed
FROM php:8.2-apache

# Copy all local repository files directly into the web server directory
COPY . /var/www/html/

# Adjust file permissions so the PHP backend can modify text logs cleanly
RUN chown -R www-data:www-data /var/www/html/ && chmod -R 755 /var/www/html/

# Expose web communication traffic on port 80
EXPOSE 80

