#!/usr/bin/env bash
# Restaura una copia (.dump) en la base indicada por DATABASE_URL_DESTINO.
# Uso: DATABASE_URL_DESTINO=postgresql://... ./scripts/restore_db.sh archivo.dump
set -euo pipefail
: "${DATABASE_URL_DESTINO:?Defina DATABASE_URL_DESTINO}"
ARCHIVO="${1:?Indique el archivo .dump}"
[ -f "$ARCHIVO" ] || { echo "No existe: $ARCHIVO"; exit 1; }
echo "Restaurando $ARCHIVO ..."
pg_restore --clean --if-exists --no-owner --dbname="$DATABASE_URL_DESTINO" "$ARCHIVO"
echo "Restauración terminada."
