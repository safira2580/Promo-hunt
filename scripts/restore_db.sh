#!/usr/bin/env bash
# Restaura un respaldo en una BD NUEVA (nunca sobrescribe la BD en uso).
# Uso: ./scripts/restore_db.sh <archivo.dump> <nombre_bd_nueva>
set -euo pipefail

ARCHIVO="${1:?Falta el archivo .dump}"
NUEVA_BD="${2:?Falta el nombre de la BD nueva}"
DB_HOST="${DB_HOST:-localhost}"
DB_PORT="${DB_PORT:-5432}"
DB_USER="${DB_USER:-promohunt}"

createdb -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER" "$NUEVA_BD"
pg_restore -h "$DB_HOST" -p "$DB_PORT" -U "$DB_USER" -d "$NUEVA_BD" --no-owner "$ARCHIVO"
echo "OK: restaurado en '$NUEVA_BD'. Verifique: SELECT count(*) FROM juego;"
