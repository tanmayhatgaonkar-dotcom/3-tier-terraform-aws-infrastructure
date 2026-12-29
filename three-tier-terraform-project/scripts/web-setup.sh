#!/bin/bash

# Update system packages
sudo dnf update -y

# Install Nginx
sudo dnf install nginx -y

# Enable and start Nginx
sudo systemctl enable nginx
sudo systemctl start nginx

# Create web directory
sudo mkdir -p /usr/share/nginx/html

echo "Web Server setup completed successfully!"