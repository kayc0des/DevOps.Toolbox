#!/bin/bash

# Update package index
sudo apt-get update -y
sudo apt-get upgrade -y

# Install Nginx and curl
sudo apt-get install -y nginx curl

# Install Node.js 20 via NodeSource
# --proto and --tlsv1.2 enforce HTTPS and a minimum TLS version to prevent redirects to insecure endpoints
curl --proto '=https' --tlsv1.2 -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt-get install -y nodejs

# Scaffold and build a Vite + React app
mkdir -p /opt/webapp
cd /opt/webapp
npm create vite@latest app -- --template react
cd app
# --ignore-scripts prevents lifecycle scripts (preinstall, postinstall, etc.) from running during install
npm install --ignore-scripts
npm run build

# Deploy the built static files to the Nginx web root
sudo cp -r /opt/webapp/app/dist/* /var/www/html/

# Configure Nginx to serve the React SPA
# try_files ensures client-side routing works (all routes fall back to index.html)
sudo tee /etc/nginx/sites-available/webapp > /dev/null << 'NGCONF'
server {
    listen 80;
    server_name _;
    root /var/www/html;
    index index.html;

    location / {
        try_files $uri $uri/ /index.html;
    }
}
NGCONF

sudo ln -sf /etc/nginx/sites-available/webapp /etc/nginx/sites-enabled/webapp
sudo rm -f /etc/nginx/sites-enabled/default

sudo systemctl enable nginx
sudo systemctl restart nginx
