#!/bin/bash
set -e

CERT_DIR=/etc/nginx/certs
KEY=${CERT_DIR}/key.pem
CERT=${CERT_DIR}/cert.pem

if [ ! -f "$KEY" ] || [ ! -f "$CERT" ]; then
  echo "Generating self-signed certificate..."
  mkdir -p "$CERT_DIR"
  openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -subj "/CN=localhost" \
    -keyout "$KEY" -out "$CERT"
fi

echo "Starting nginx..."
nginx -g 'daemon off;'
