#!/bin/bash

# Update system packages
apt update

# Install Apache Web Server
apt install -y apache2

# Start Apache service
systemctl start apache2

# Enable Apache on boot
systemctl enable apache2

# Create a custom web page
echo "Hello from Auto-Scaled VM" > /var/www/html/index.html