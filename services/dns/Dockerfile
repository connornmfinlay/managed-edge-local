FROM ubuntu:24.04
RUN apt-get update && apt-get install -y --no-install-recommends bind9 bind9utils dnsutils ca-certificates freeipa-client && \
    rm -rf /var/lib/apt/lists/*
COPY ./etc/bind /etc/bind
VOLUME ["/var/lib/bind"]
CMD ["named","-g","-c","/etc/bind/named.conf","-u","bind"]

# Copy FreeIPA auto-enroll script
COPY usr/local/bin/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
