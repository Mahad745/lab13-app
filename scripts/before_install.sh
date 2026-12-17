#!/bin/bash
set -e
# Install nginx only if it is missing
command -v nginx >/dev/null || dnf install -y nginx
mkdir -p /var/www/lab13
