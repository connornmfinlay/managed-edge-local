FROM ubuntu:22.04
ENV DEBIAN_FRONTEND=noninteractive
ARG CMK_DEB=https://download.checkmk.com/checkmk/2.2.0p32/check-mk-raw-2.2.0p32_0.jammy_amd64.deb
RUN apt-get update && apt-get install -y wget ca-certificates apache2 && \
    wget -O /tmp/cmk.deb ${CMK_DEB} && \
    apt-get install -y /tmp/cmk.deb && rm /tmp/cmk.deb && \
    rm -rf /var/lib/apt/lists/*
COPY ./bootstrap.sh /bootstrap.sh
RUN chmod +x /bootstrap.sh
EXPOSE 5000
CMD ["/bootstrap.sh"]

# Copy FreeIPA auto-enroll script
COPY usr/local/bin/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
