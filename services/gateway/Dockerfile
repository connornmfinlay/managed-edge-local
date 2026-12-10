FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive TZ=Etc/UTC
RUN apt-get update && apt-get install -y --no-install-recommends \
    iproute2 iptables iputils-ping tcpdump ca-certificates tini && \
    rm -rf /var/lib/apt/lists/*
COPY --chmod=644 ./etc/iptables.rules /etc/iptables.rules
ENTRYPOINT ["/usr/bin/tini","--"]
CMD ["/bin/sh","-lc","iptables-restore < /etc/iptables.rules && tail -f /dev/null"]

# Copy FreeIPA auto-enroll script
COPY usr/local/bin/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
