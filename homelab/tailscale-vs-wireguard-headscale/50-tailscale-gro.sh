#!/bin/sh
# TechLoverHD Production Config: Persistent UDP GRO Forwarding for Tailscale Linux Gateways
# Guide: https://techloverhd.com/2026/12/tailscale-vs-wireguard-headscale-vpn-guide/
#
# Install on Ubuntu 24.04 LTS / Debian 12+ subnet routers & exit nodes (Linux kernel 6.2+):
#   sudo install -m 755 50-tailscale-gro.sh /etc/networkd-dispatcher/routable.d/50-tailscale
#   sudo /etc/networkd-dispatcher/routable.d/50-tailscale

set -eu

NETDEVS=$( (ip -4 -o route get 8.8.8.8; ip -6 -o route get 2001:4860:4860::8888) 2>/dev/null \
  | awk '{for (i = 1; i < NF; i++) if ($i == "dev") print $(i + 1)}' \
  | sort -u )

for NETDEV in $NETDEVS; do
  if command -v ethtool >/dev/null 2>&1; then
    ethtool -K "$NETDEV" rx-udp-gro-forwarding on rx-gro-list off 2>/dev/null || true
  fi
done
