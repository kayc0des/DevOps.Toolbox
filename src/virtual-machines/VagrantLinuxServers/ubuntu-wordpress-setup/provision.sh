#!/bin/bash

# Update package index and upgrade existing packages to latest versions
sudo apt-get update -y
sudo apt-get upgrade -y

# Install Apache, MySQL, PHP and all WordPress-required PHP extensions
sudo apt-get install -y apache2 \
                        ghostscript \
                        libapache2-mod-php \
                        mysql-server \
                        php \
                        php-bcmath \
                        php-curl \
                        php-imagick \
                        php-intl \
                        php-json \
                        php-mbstring \
                        php-mysql \
                        php-xml \
                        php-zip

# Create the web root and assign ownership to the Apache user
sudo mkdir -p /srv/www
sudo chown www-data: /srv/www

# Download and extract the latest WordPress release directly into the web root
curl https://wordpress.org/latest.tar.gz | sudo -u www-data tar zx -C /srv/www

# Write the Apache virtual host config for WordPress
sudo tee /etc/apache2/sites-available/wordpress.conf > /dev/null << 'WPCONF'
<VirtualHost *:80>
    DocumentRoot /srv/www/wordpress
    <Directory /srv/www/wordpress>
        Options FollowSymLinks
        AllowOverride Limit Options FileInfo
        DirectoryIndex index.php
        Require all granted
    </Directory>
    <Directory /srv/www/wordpress/wp-content>
        Options FollowSymLinks
        Require all granted
    </Directory>
</VirtualHost>
WPCONF

# Enable the WordPress site, enable mod_rewrite for permalinks, disable the default site
sudo a2ensite wordpress
sudo a2enmod rewrite
sudo a2dissite 000-default

# Create the WordPress database and user
# Note: password is intentionally simple — this VM is for local development only
mysql -u root -e 'CREATE DATABASE wordpress;'
mysql -u root -e 'CREATE USER wordpress@localhost IDENTIFIED BY "admin123";'
mysql -u root -e 'GRANT SELECT,INSERT,UPDATE,DELETE,CREATE,DROP,ALTER ON wordpress.* TO wordpress@localhost;'
mysql -u root -e 'FLUSH PRIVILEGES;'

# Populate wp-config.php with the database credentials
sudo -u www-data cp /srv/www/wordpress/wp-config-sample.php /srv/www/wordpress/wp-config.php
sudo -u www-data sed -i 's/database_name_here/wordpress/' /srv/www/wordpress/wp-config.php
sudo -u www-data sed -i 's/username_here/wordpress/' /srv/www/wordpress/wp-config.php
sudo -u www-data sed -i 's/password_here/admin123/' /srv/www/wordpress/wp-config.php

# Restart services to apply all config changes and enable them to start on boot
sudo systemctl restart mysql
sudo systemctl enable mysql
sudo systemctl restart apache2
sudo systemctl enable apache2
