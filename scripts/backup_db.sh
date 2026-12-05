#!/usr/bin/env bash
# Respaldo de la BD de PromoHunt. Requiere pg_dump y PGPASSWORD (o ~/.pgpass).
set -euo pipefail

DB_HOST="${DB_HOST:-localhost}"
DB_PORT="${DB_PORT:-5432}"
DB_USER="${DB_USER:-promohunt}"
DB_NAME="${DB_NAME:-descuentos_juegos}"
BACKUP_DIR="${BACKUP_DIR:-./backups}"
RETENCION_DIAS="${RETENCION_DIAS:-7}"

mkdir -p "$BACKUP_DIR"
ARCHIVO="$BACKUP_DIR/promohunt_$(date +%F_%H%M).dump"

pg_dump -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER" -d "$DB_NAME" -Fc -f "$ARCHIVO"

# Verifica que el archivo se pueda leer
pg_restore --list "$ARCHIVO" > /dev/null
echo "OK: respaldo creado y verificado -> $ARCHIVO"

# Borra los respaldos diarios más viejos que la retención
find "$BACKUP_DIR" -name 'promohunt_*.dump' -mtime +"$RETENCION_DIAS" -delete
