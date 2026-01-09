FROM ubuntu:22.04
RUN apt-get update && apt-get install -y nginx openssl ca-certificates && rm -rf /var/lib/apt/lists/*
RUN mkdir -p /etc/nginx/certs /var/www/html
COPY nginx.conf /etc/nginx/nginx.conf
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
EXPOSE 80 443
CMD ["/entrypoint.sh"]
