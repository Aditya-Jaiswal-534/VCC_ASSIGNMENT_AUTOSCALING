apt-get update
apt-get install -y apache2 stress
echo "<h1>Cloud Assignment: Auto-scaling Demo</h1><p>VM Hostname: $(hostname)</p>" > /var/www/html/index.html
systemctl enable apache2
systemctl start apache2