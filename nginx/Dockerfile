FROM nginx:alpine

RUN apk add --no-cache openssl
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Скрипты из этой папки выполняются перед запуском nginx.
COPY generate-certificate.sh /docker-entrypoint.d/15-generate-certificate.sh
RUN chmod 755 /docker-entrypoint.d/15-generate-certificate.sh
