# Home Assistant 2026.12.1 + Mosquitto 2.1.4 + Zigbee2MQTT 2.14.4 Docker Compose Stack

Production-hardened Docker Compose stack for running Home Assistant Container alongside an authenticated Eclipse Mosquitto MQTT broker and Zigbee2MQTT with reboot-proof `/dev/serial/by-id/` USB coordinator passthrough.

- **Canonical Guide:** [Home Assistant Docker Compose: Full MQTT & Zigbee2MQTT Stack](https://techloverhd.com/2026/12/home-assistant-docker-compose-zigbee2mqtt-guide/)
- **Tested Environment:** Ubuntu 24.04.5 LTS & Debian 12/13 (64-bit), Docker Engine v27.5 & Compose v2, Intel N100 Mini PC (16GB RAM), SONOFF Zigbee 3.0 USB Dongle Plus (MG24)

## Files Included

- `compose.yaml`: Pinned images (`home-assistant:2026.12.1`, `eclipse-mosquitto:2.1.4-alpine`, `koenkk/zigbee2mqtt:2.14.4`), `stop_grace_period: 60s`, loopback-scoped ports, and `group_add: ["dialout"]`.
- `mosquitto/config/mosquitto.conf`: Explicit `listener 1883`, `allow_anonymous false`, and hashed `password_file`.
- `zigbee2mqtt/data/configuration.yaml.example`: Zigbee2MQTT v2 (`version: 5`) config using `adapter: ember`, `channel: 25`, and `GENERATE` cryptographic keys.
