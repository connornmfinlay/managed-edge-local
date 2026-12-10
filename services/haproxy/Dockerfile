FROM ubuntu:24.04
RUN apt-get update && apt-get install -y --no-install-recommends haproxy ca-certificates curl freeipa-client && \
    rm -rf /var/lib/apt/lists/*
COPY ./etc/haproxy /etc/haproxy
CMD ["haproxy","-f","/etc/haproxy/haproxy.cfg","-db"]

# Copy FreeIPA auto-enroll script
COPY usr/local/bin/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
