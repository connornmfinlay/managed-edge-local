# managed-edge-local

Docker Compose stack that mirrors the `managededge` production topology locally for development and testing. Each service runs from its own Dockerfile on isolated frontend/backend bridge networks, with bind-mounted config under `volumes/`:

- `gateway`, `haproxy`, `nginx` — edge routing/proxy layer
- `dns` — local DNS resolution for the stack
- `mft` — Serv-U-style managed file transfer service
- `checkmk`, `wazuh` — monitoring/SIEM agents
- `support` — auth/support service

Brought up with `docker compose up` from this directory (`.env` and `networks/*.subnet` define the network layout).
