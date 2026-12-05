# Pi-hole v6 vs AdGuard Home v1.0.1 Docker DNS Stacks

Production Docker Compose stacks and `systemd-resolved` port 53 remediation script for the TechLoverHD benchmark and setup guide:
- **Guide:** https://techloverhd.com/2026/12/pihole-v6-vs-adguard-home-docker/

## Files
- `adguard-compose.yaml`: Pinned `adguard/adguardhome:v1.0.1` stack with loopback-bound admin ports (`127.0.0.1:8080`, `127.0.0.1:3000`).
- `pihole-v6-compose.yaml`: Pinned `pihole/pihole:2026.11.0` stack using declarative `FTLCONF_*` variables.
- `systemd-resolved-free-port-53.sh`: Safely frees host port 53 on Ubuntu 24.04 LTS / Debian 12+ without breaking host DNS resolution.
