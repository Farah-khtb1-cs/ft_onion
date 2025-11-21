#!/bin/bash
set -e

# create nginx log files if missing and set ownership
touch /var/log/nginx/access.log /var/log/nginx/error.log
chown www-data:www-data /var/log/nginx/*.log

# Start SSH in background
/usr/sbin/sshd -D &

# Start Nginx in background
/usr/sbin/nginx -g 'daemon off;' &

# Start Tor in foreground (exec replaces shell with tor process)
exec su -s /bin/bash debian-tor -c "/usr/bin/tor -f /etc/tor/torrc"
