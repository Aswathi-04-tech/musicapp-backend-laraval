#!/bin/sh

# Generate app key if needed
if [ -z "$APP_KEY" ]; then
    php artisan key:generate --no-interaction --force
fi

php artisan migrate --force
php artisan cache:clear
php artisan view:clear
php artisan route:cache

# Start PHP-FPM and Nginx
php-fpm -D
nginx -g "daemon off;"
