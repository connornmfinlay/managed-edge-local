FROM ubuntu:22.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y curl gnupg lsb-release ca-certificates && \
    curl -s https://packages.wazuh.com/key/GPG-KEY-WAZUH | gpg --dearmor > /usr/share/keyrings/wazuh.gpg && \
    echo "deb [signed-by=/usr/share/keyrings/wazuh.gpg] https://packages.wazuh.com/4.x/apt/ stable main" > /etc/apt/sources.list.d/wazuh.list && \
    apt-get update && apt-get install -y wazuh-manager && \
    rm -rf /var/lib/apt/lists/*
COPY ./etc/wazuh/ossec.conf /var/ossec/etc/ossec.conf
EXPOSE 1514/udp 1515/tcp 55000/tcp
CMD ["/var/ossec/bin/wazuh-control","start","&&","tail","-f","/var/ossec/logs/ossec.log"]

# Copy FreeIPA auto-enroll script
COPY usr/local/bin/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
