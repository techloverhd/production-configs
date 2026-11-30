#!/usr/bin/env bash
set -euo pipefail

STACK_DIR="${STACK_DIR:-/opt/n8n-ollama}"
BACKUP_DIR="${STACK_DIR}/backups"
RETENTION_DAYS="${RETENTION_DAYS:-14}"

mkdir -p "${BACKUP_DIR}"
cd "${STACK_DIR}"

set -a
# shellcheck disable=SC1091
source "${STACK_DIR}/.env"
set +a

OUT_FILE="${BACKUP_DIR}/n8n-db-$(date +%F).sql.gz"
docker compose exec -T postgres pg_dump -U "${POSTGRES_USER}" -d "${POSTGRES_DB}" | gzip > "${OUT_FILE}"
find "${BACKUP_DIR}" -name "n8n-db-*.sql.gz" -mtime "+${RETENTION_DAYS}" -delete

echo "Backup completed: ${OUT_FILE}"
