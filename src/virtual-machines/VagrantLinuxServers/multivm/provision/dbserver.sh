#!/bin/bash

# Update package index
sudo apt-get update -y
sudo apt-get upgrade -y

# Install PostgreSQL
sudo apt-get install -y postgresql postgresql-contrib

# Allow PostgreSQL to listen on all interfaces so other VMs can connect
sudo sed -i "s/#listen_addresses = 'localhost'/listen_addresses = '*'/" \
    /etc/postgresql/*/main/postgresql.conf

# Allow password-authenticated connections from any host on the private network
echo "host    all             all             0.0.0.0/0               md5" \
    | sudo tee -a /etc/postgresql/*/main/pg_hba.conf

# Create an app database and user
# Note: credentials are intentionally simple — local dev environment only
sudo -u postgres psql -c "CREATE USER appuser WITH PASSWORD 'apppassword';"
sudo -u postgres psql -c "CREATE DATABASE appdb OWNER appuser;"

sudo systemctl enable postgresql
sudo systemctl restart postgresql
