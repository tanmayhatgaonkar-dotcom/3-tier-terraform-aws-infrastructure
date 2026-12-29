#!/bin/bash

# Update system packages
sudo dnf update -y

# Install Nginx
sudo dnf install nginx -y

# Install PHP and PHP-FPM
sudo dnf install php php-fpm php-mysqlnd -y

# Enable and start Nginx
sudo systemctl enable nginx
sudo systemctl start nginx

# Enable and start PHP-FPM
sudo systemctl enable php-fpm
sudo systemctl start php-fpm

echo "Application Server setup completed successfully!"