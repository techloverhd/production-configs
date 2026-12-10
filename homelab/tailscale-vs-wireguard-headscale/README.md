# Tailscale vs WireGuard & Self-Hosted Headscale Companion Configs

Production reference configurations for the TechLoverHD architecture and performance guide:
- **Guide:** https://techloverhd.com/2026/12/tailscale-vs-wireguard-headscale-vpn-guide/

## Files

- `wg0-mss-clamp.conf`: Break-glass kernel WireGuard (`wireguard.ko`) gateway configuration using `10.66.0.0/24` (zero overlap with Tailscale `100.64.0.0/10`), PPPoE-safe `MTU = 1412`, and TCP MSS clamping (`iptables` + `nftables` reference).
- `50-tailscale-gro.sh`: `networkd-dispatcher` hook for Linux 6.2+ Tailscale subnet routers and exit nodes enabling persistent `rx-udp-gro-forwarding on rx-gro-list off`.
- `headscale-compose.yml`: Pinned `ghcr.io/juanfont/headscale:v0.29.8` Docker Compose stack bound strictly to `127.0.0.1` for reverse-proxy TLS termination and Tailscale `v1.106+` `ML-KEM-768` peer capability support.

## Quick Verification

```bash
# Validate Docker Compose syntax
docker compose -f headscale-compose.yml config --quiet

# Install persistent UDP GRO hook on Ubuntu 24.04 LTS
sudo install -m 755 50-tailscale-gro.sh /etc/networkd-dispatcher/routable.d/50-tailscale
sudo /etc/networkd-dispatcher/routable.d/50-tailscale
```
