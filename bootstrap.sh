#!/bin/bash
apt-get update
apt-get install -y apache2
mkdir -p /var/www/site_05
echo "<h1>Lab 3 - Variant 05 - Done by Mykola</h1>" > /var/www/site_05/index.html
sed -i 's/Listen 80/Listen 8008/' /etc/apache2/ports.conf
cat <<EOF > /etc/apache2/sites-available/000-default.conf
<VirtualHost *:8008>
    DocumentRoot /var/www/site_05
</VirtualHost>
EOF
systemctl restart apache2