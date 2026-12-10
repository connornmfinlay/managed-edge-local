FROM ubuntu:24.04
RUN apt-get update && apt-get install -y --no-install-recommends openssh-server vsftpd ca-certificates && \
    rm -rf /var/lib/apt/lists/*
RUN useradd -m -d /data/mft -s /usr/sbin/nologin mft && echo "mft:mft" | chpasswd
RUN mkdir -p /var/run/sshd /data && chown -R mft:mft /data
COPY ./etc/ssh/sshd_config /etc/ssh/sshd_config
COPY ./etc/vsftpd.conf /etc/vsftpd.conf
EXPOSE 22
CMD ["/bin/sh","-lc","/usr/sbin/sshd -D -e"]

# Copy FreeIPA auto-enroll script
COPY usr/local/bin/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
