#!/bin/bash
set -euxo pipefail
exec > /var/log/user-data.log 2>&1

# 1. Update the OS and install the LAMP stack
export DEBIAN_FRONTEND=noninteractive
apt-get update -y
apt-get install -y apache2 mysql-server php php-mysql libapache2-mod-php \
  php-curl php-gd php-mbstring php-xml php-zip wget unzip

systemctl enable --now apache2
systemctl enable --now mysql

# 2. Create the WordPress database and user (values come from Terraform)
mysql -e "CREATE DATABASE IF NOT EXISTS ${db_name};"
mysql -e "CREATE USER IF NOT EXISTS '${db_user}'@'localhost' IDENTIFIED BY '${db_password}';"
mysql -e "GRANT ALL PRIVILEGES ON ${db_name}.* TO '${db_user}'@'localhost';"
mysql -e "FLUSH PRIVILEGES;"

# 3. Download WordPress into the web root
cd /tmp
wget -q https://wordpress.org/latest.tar.gz
tar -xzf latest.tar.gz
rm -f /var/www/html/index.html
cp -r wordpress/* /var/www/html/

# 4. Configure wp-config.php with the database details
cd /var/www/html
cp wp-config-sample.php wp-config.php
sed -i "s|database_name_here|${db_name}|" wp-config.php
sed -i "s|username_here|${db_user}|" wp-config.php
sed -i "s|password_here|${db_password}|" wp-config.php

# 5. Fix permissions and restart Apache
chown -R www-data:www-data /var/www/html
find /var/www/html -type d -exec chmod 755 {} \;
find /var/www/html -type f -exec chmod 644 {} \;
systemctl restart apache2