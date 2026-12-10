FROM ubuntu:24.04
RUN apt-get update && apt-get install -y --no-install-recommends \
    openssh-client dnsutils iputils-ping curl wget jq netcat-traditional \
    vim htop nmap git ca-certificates freeipa-client && \
    rm -rf /var/lib/apt/lists/*
COPY ./etc/motd /etc/motd
CMD ["bash","-lc","echo 'Support shell ready'; exec bash"]

# Copy FreeIPA auto-enroll script
COPY usr/local/bin/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
