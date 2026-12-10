# TechLoverHD Production Configs & Homelab Stacks

[![License: MIT](https://img.shields.io/badge/License-MIT-emerald.svg)](LICENSE)
[![Tested On](https://img.shields.io/badge/Hardware-Late%202026%20Baseline-blue.svg)](https://techloverhd.com)
[![Canonical Docs](https://img.shields.io/badge/Guides-TechLoverHD.com-orange.svg)](https://techloverhd.com)

Production-hardened, real-hardware-verified configurations, Docker Compose templates, Android power-user scripts, and local AI benchmarks published by [TechLoverHD](https://techloverhd.com).

Every configuration in this repository is actively tested on physical hardware:
- **Server:** Ubuntu 24.04 LTS (Kernel 6.8+), Docker Engine 27+, OpenResty / Nginx.
- **Mobile Hardware:** Samsung Galaxy S25 Ultra (Snapdragon 8 Elite, 12GB RAM, 1TB Storage, One UI 9 / Android 16-17) and Google Pixel (GrapheneOS).

---

## Repository Index

### 1. Docker Homelab Stacks (`/docker`)
| Stack | Primary Components | Canonical Step-by-Step Guide |
| :--- | :--- | :--- |
| [`headscale`](docker/headscale) | Headscale v0.29.8 mesh VPN server, embedded DERP & ML-KEM-768 PQC | [Headscale Docker Setup Guide](https://techloverhd.com/2026/10/self-host-headscale-docker-tailscale-vpn-guide/) |
| [`immich`](docker/immich) | Immich, PostgreSQL + pgvector, Redis, Machine Learning | [Immich GPU Transcoding Guide](https://techloverhd.com/2026/10/self-host-immich-docker-gpu-transcoding-guide/) |
| [`open-webui-ollama`](docker/open-webui-ollama) | Open WebUI, Ollama daemon, SearXNG privacy search | [Private ChatGPT Docker Guide](https://techloverhd.com/2026/10/self-host-open-webui-ollama-searxng-docker-guide/) |
| [`vaultwarden`](docker/vaultwarden) | Vaultwarden, Cloudflare R2 automated Restic backups | [Vaultwarden Restic Backup Guide](https://techloverhd.com/2026/10/vaultwarden-docker-restic-cloudflare-r2-backup/) |
| [`nginx-proxy-manager`](docker/nginx-proxy-manager) | NPM, SQLite / MariaDB, automated Let's Encrypt SSL | [Nginx Proxy Manager Guide](https://techloverhd.com/2026/11/self-host-nginx-proxy-manager-docker-guide/) |
| [`nextcloud-aio`](docker/nextcloud-aio) | Nextcloud All-in-One mastercontainer, Redis, Postgres | [Nextcloud AIO Docker Guide](https://techloverhd.com/2026/10/self-host-nextcloud-aio-docker-guide/) |
| [`uptime-kuma`](docker/uptime-kuma) | Uptime Kuma v2.5+, non-root Docker socket proxy | [Uptime Kuma Docker Setup Guide](https://techloverhd.com/2026/11/self-host-uptime-kuma-docker-guide/) |
| [`beszel`](docker/beszel) | Beszel v0.21.2 Hub & Agent, NVML GPU telemetry, S.M.A.R.T. disk monitoring | [Beszel Docker Monitoring Guide](https://techloverhd.com/2026/11/self-host-beszel-docker-server-monitoring/) |
| [`simplex-chat`](docker/simplex-chat) | SimpleX SMP relay, XFTP file server v7.1.4, ntfy UnifiedPush | [SimpleX Chat Setup Guide](https://techloverhd.com/2026/11/simplex-chat-setup-without-user-ids/) |
| [`zero-downtime-nginx`](docker/zero-downtime-nginx) | Nginx 1.27 Alpine, atomic rsync directory swaps, graceful reloads | [Zero-Downtime Docker Nginx Guide](https://techloverhd.com/2026/11/zero-downtime-docker-nginx-deployment-guide/) |
| [`jellyfin`](docker/jellyfin) | Jellyfin 12.4 non-root Docker Compose, Intel QSV/VA-API & NVIDIA NVENC | [Jellyfin vs Plex Docker Setup Guide](https://techloverhd.com/2026/12/jellyfin-vs-plex-docker-hardware-transcoding/) |
| [`home-assistant-docker`](homelab/home-assistant-docker) | Home Assistant 2026.12.1, authenticated Mosquitto 2.1.4, Zigbee2MQTT 2.14.4 | [Home Assistant Docker Compose Guide](https://techloverhd.com/2026/12/home-assistant-docker-compose-zigbee2mqtt-guide/) |
| [`tailscale-vs-wireguard-headscale`](homelab/tailscale-vs-wireguard-headscale) | Break-glass `wg0` MSS clamp (`10.66.0.0/24`), Linux UDP GRO hook & Headscale `v0.29.8` Compose | [Tailscale vs WireGuard & Headscale Guide](https://techloverhd.com/2026/12/tailscale-vs-wireguard-headscale-vpn-guide/) |

---

### 2. Android Power-User Utilities (`/android`)
| Tool / Utility | Scope & Features | Canonical Step-by-Step Guide |
| :--- | :--- | :--- |
| [`debloat-lists`](android/debloat-lists) | Safe Canta / Shizuku debloat lists for Samsung & Pixel | [Rootless Android Debloat Guide](https://techloverhd.com/2026/10/debloat-android-phone-without-root-pc/) |
| [`gcam-s25-ultra`](android/gcam-s25-ultra) | Calibrated BigKaka AGC 9.6 `.agc` profile & Camera2 lens mapping for S25 Ultra | [Galaxy S25 Ultra GCam & XML Guide](https://techloverhd.com/2026/11/gcam-port-samsung-galaxy-s25-ultra-config-xml/) |
| [`wireless-adb`](android/wireless-adb) | Non-root Wi-Fi ADB pairing script for Shizuku & term | [Shizuku Wireless Debugging Guide](https://techloverhd.com/2026/10/shizuku-apk-download-wireless-debugging-setup-guide/) |
| [`termux-bootstraps`](android/termux-bootstraps) | Proot-distro Debian + XFCE desktop environment via VNC | [Termux Linux Desktop Guide](https://techloverhd.com/2026/10/termux-apk-download-install-linux-desktop-android-guide/) |

---

### 3. Local AI & VRAM Benchmarks (`/ai-benchmarks` & `/ai`)
| Benchmark Sheet / Stack | Coverage | Canonical Step-by-Step Guide |
| :--- | :--- | :--- |
| [`n8n-ollama`](ai/n8n-ollama) | Hardened n8n 2.49.9 + PostgreSQL 16 + Ollama 0.40.19 + Qdrant v1.20.2 Compose stack & backup script | [Self-Host n8n with Ollama in Docker Guide](https://techloverhd.com/2026/11/self-host-n8n-ollama-docker-compose/) |
| [`snapdragon-8-elite-vs-apple-a18-pro`](ai-benchmarks/snapdragon-8-elite-vs-apple-a18-pro) | Qualcomm Oryon vs Apple A18 Pro GGUF tokens/sec, memory bandwidth & 8GB Jetsam crashes | [Snapdragon 8 Elite vs A18 Pro Guide](https://techloverhd.com/2026/11/snapdragon-8-elite-a18-pro-llm/) |
| [`cline-ollama`](ai/cline-ollama) | Custom 32K context Modelfile, systemd Flash Attention overrides & .clinerules | [Cline + Ollama Local AI Coding Agent Guide](https://techloverhd.com/2026/11/cline-ollama-local-ai-agent-guide/) |
| [`vram-math-quantization-matrix.md`](ai-benchmarks/vram-math-quantization-matrix.md) | DeepSeek-R1 & Llama 3 VRAM formulas (Q4_K_M vs Q8 vs FP16) | [Local LLM VRAM Math Guide](https://techloverhd.com/2026/10/run-deepseek-r1-llama-3-locally-vram-ollama-guide/) |
| [`snapdragon-npu-benchmarks.md`](ai-benchmarks/snapdragon-npu-benchmarks.md) | Snapdragon 8 Elite tokens/sec via PocketPal AI (GGUF) | [Run Local AI on Android Guide](https://techloverhd.com/2026/10/run-local-ai-android-apk-pocketpal-offline-guide/) |

---

### 4. Linux & Security Hardening (`/security`)
| Tool / Utility | Scope & Features | Canonical Step-by-Step Guide |
| :--- | :--- | :--- |
| [`yubikey-linux-hardening`](security/yubikey-linux-hardening) | PAM U2F sudo 2FA, OpenSSH `ed25519-sk` resident keys & KeePassXC toolchain | [Best YubiKey for Android & Linux Guide](https://techloverhd.com/2026/11/best-yubikey-for-android-and-linux/) |

---

## Contributing & Issues

Feel free to open an issue or submit a pull request if you encounter version bumps or upstream configuration schema changes. 

All documentation is maintained according to the [TechLoverHD Editorial Protocol](https://techloverhd.com).
