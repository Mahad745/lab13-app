#!/bin/bash
set -e
chmod -R a+rX /var/www/lab13
nginx -t
systemctl enable nginx
systemctl restart nginx
