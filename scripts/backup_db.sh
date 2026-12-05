#!/usr/bin/env bash
# Crea una copia de seguridad comprimida de la base PostgreSQL.
# Uso: DATABASE_URL=postgresql://... ./scripts/backup_db.sh [directorio]
set -euo pipefail
: "${DATABASE_URL:?Defina DATABASE_URL}"
DIR="${1:-backups}"
mkdir -p "$DIR"
ARCHIVO="$DIR/promohunt_$(date +%F_%H%M).dump"
pg_dump "$DATABASE_URL" --format=custom --no-owner --file="$ARCHIVO"
echo "Copia creada: $ARCHIVO ($(du -h "$ARCHIVO" | cut -f1))"
