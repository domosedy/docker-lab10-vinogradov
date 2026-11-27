#!/bin/sh
set -eu

umask 077
openssl req -x509 -nodes -newkey rsa:2048 -sha256 -days 365 \
    -keyout /etc/nginx/localhost.key \
    -out /etc/nginx/localhost.crt \
    -subj "/CN=localhost" \
    -addext "subjectAltName=DNS:localhost,IP:127.0.0.1"
