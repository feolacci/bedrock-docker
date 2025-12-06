#!/bin/bash
set -e

# Ensure www-data has the correct UID
if [ "$(id -u www-data)" != "$PHP_USER_ID" ]; then
    echo "Switching uid for 'www-data' to $PHP_USER_ID"
    usermod -u "$PHP_USER_ID" www-data
fi

# Ensure /var/www/html is owned by www-data
if [ "$(stat -c %u /var/www/html)" != "$PHP_USER_ID" ]; then
    echo "Changing ownership of /var/www/html to www-data:www-data"
    chown -R www-data:www-data /var/www/html
fi

exec "$@"
