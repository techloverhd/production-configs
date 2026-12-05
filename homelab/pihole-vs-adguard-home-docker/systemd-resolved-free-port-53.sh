#!/usr/bin/env bash
set -euo pipefail

# 1. Confirm whether systemd-resolved currently holds port 53
sudo ss -tulpn | grep ':53' || true

# 2. Disable only the local stub listener and assign explicit host upstreams
sudo mkdir -p /etc/systemd/resolved.conf.d
sudo tee /etc/systemd/resolved.conf.d/adguard-pihole.conf > /dev/null <<'EOF'
[Resolve]
DNS=1.1.1.1 9.9.9.9
DNSStubListener=no
EOF

# 3. Point /etc/resolv.conf directly to the upstream resolv file and restart
sudo mv /etc/resolv.conf /etc/resolv.conf.backup
sudo ln -s /run/systemd/resolve/resolv.conf /etc/resolv.conf
sudo systemctl restart systemd-resolved

# 4. Verify port 53 returns empty output and host DNS still resolves
sudo ss -tulpn | grep ':53' || true
getent hosts github.com
