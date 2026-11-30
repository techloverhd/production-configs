# Hardened n8n + Ollama Local AI Automation Stack

Production-hardened Docker Compose stack pairing pinned **n8n 2.49.9** with health-checked **PostgreSQL 16**, loopback-bound port `5678`, automated 7-day execution pruning, and optional Compose profiles for containerized **Ollama 0.40.19** (`ollama-local`) and API-key-protected **Qdrant v1.20.2** (`rag`).

## Canonical Tutorial
Full architecture walkthrough, `ECONNREFUSED` port `11434` fixes, local AI webhook workflow setup, Nginx Proxy Manager WebSocket rules, and disaster recovery instructions:
**[Self-Host n8n with Ollama in Docker Compose: Local AI Agent Guide (TechLoverHD)](https://techloverhd.com/2026/11/self-host-n8n-ollama-docker-compose/)**

## Included Files
- `docker-compose.yml`: Pinned `n8nio/n8n`, `postgres:16-alpine`, `ollama/ollama`, and `qdrant/qdrant` stack with `127.0.0.1:5678` loopback binding, `host-gateway` mapping, `N8N_WEBHOOK_URL`, and automated execution pruning (`EXECUTIONS_DATA_MAX_AGE=168`).
- `.env.example`: Pinned image tags and secret template (copy to `.env`, generate 3 keys with `openssl rand -hex 32`, and run `chmod 600 .env`).
- `ollama.service.d-override.conf`: Optional systemd drop-in (`/etc/systemd/system/ollama.service.d/override.conf`) when connecting Dockerized n8n to host-installed Ollama via `http://host.docker.internal:11434` behind UFW subnet rules.
- `backup-postgres.sh`: Consistent online `pg_dump | gzip` backup script with 14-day retention.

## Quick Start

```bash
cp .env.example .env
# Generate 3 independent 256-bit secrets and paste into .env
openssl rand -hex 32
openssl rand -hex 32
openssl rand -hex 32
chmod 600 .env

# Option A: Core n8n + PostgreSQL control plane (host Ollama or remote GPU node)
docker compose up -d

# Option B: Single-host stack including containerized Ollama + Qdrant
docker compose --profile ollama-local --profile rag up -d
```

### Verify Container-to-Ollama Reachability
```bash
# Shared Compose stack (Pattern A)
docker compose exec n8n wget -qO- http://ollama:11434/api/tags

# Host-installed Ollama (Pattern B)
docker compose exec n8n wget -qO- http://host.docker.internal:11434/api/tags
```

### UFW Rules (Required for Host-Installed Ollama Pattern B)
```bash
sudo ufw allow from 172.16.0.0/12 to any port 11434 proto tcp comment 'Docker n8n to Ollama'
sudo ufw allow from 100.64.0.0/10 to any port 11434 proto tcp comment 'Mesh VPN to Ollama'
sudo ufw deny 11434/tcp
```

### Nginx Proxy Manager Advanced Tab Snippet
```nginx
proxy_buffering off;
proxy_cache off;
proxy_read_timeout 300s;
proxy_send_timeout 300s;
```

### n8n 2.49.x Respond to Webhook Note
In `Basic LLM Chain` v1.9+, Ollama JSON output is auto-parsed into top-level `$json` keys rather than a raw `$json.text` string. Use a defensive expression in **Respond to Webhook** to avoid empty HTTP 200 bodies:
```js
={{ { "status": "ok", "model": "qwen2.5:7b-instruct-q4_K_M", "result": typeof $json.text === "string" ? JSON.parse($json.text) : $json } }}
```
