FROM ubuntu:24.04
RUN apt-get update && apt-get install -y --no-install-recommends nginx curl freeipa-client && \
    rm -rf /var/lib/apt/lists/*
COPY ./etc/nginx /etc/nginx
RUN install -d /var/www/html
CMD ["nginx","-g","daemon off;"]

# Copy FreeIPA auto-enroll script
COPY usr/local/bin/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
