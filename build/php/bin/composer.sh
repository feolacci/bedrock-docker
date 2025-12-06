#!/bin/bash
set -e

# Run Composer as the www-data user
exec gosu www-data /usr/local/bin/composer.phar "$@"
