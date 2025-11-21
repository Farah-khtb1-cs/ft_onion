FROM debian:bullseye-slim

# Install required packages
RUN apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y \
    nginx \
    tor \
    openssh-server \
    && rm -rf /var/lib/apt/lists/*

# Create necessary directories and set permissions
RUN mkdir -p /var/www/html \
    && mkdir -p /var/lib/tor/hidden_service \
    && mkdir -p /var/run/sshd \
    && mkdir -p /run/tor \
    && mkdir -p /var/log/nginx \
    && mkdir -p /var/lib/nginx/body \
    && chown -R debian-tor:debian-tor /var/lib/tor \
    && chmod 700 /var/lib/tor/hidden_service \
    && chown -R www-data:www-data /var/www/html /var/log/nginx

# Copy configuration files
COPY nginx.conf /etc/nginx/nginx.conf
COPY torrc /etc/tor/torrc
COPY sshd_config /etc/ssh/sshd_config
COPY index.html /var/www/html/index.html
COPY start.sh /start.sh

# generate ssh host keys
RUN ssh-keygen -A

# create root password (insecure for production; ok for local/validation)
RUN echo "root:root" | chpasswd

# permissions
RUN chmod +x /start.sh

# expose ports
EXPOSE 80 4242

# run as root so services can bind and manage files
USER root

# start services
CMD ["/start.sh"]
