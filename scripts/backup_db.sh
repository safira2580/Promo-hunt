#!/usr/bin/env bash
# Crea una copia de seguridad comprimida de la base PostgreSQL.
# Uso: DATABASE_URL=postgresql://... ./scripts/backup_db.sh [directorio]
# Si BACKUP_PASSPHRASE está definida, la copia se cifra (AES-256) y solo queda el .dump.gpg.
# Si BACKUP_ETIQUETA está definida (p. ej. pre-migracion-manual), va en el nombre del archivo.
set -euo pipefail
: "${DATABASE_URL:?Defina DATABASE_URL}"
DIR="${1:-backups}"
mkdir -p "$DIR"
ETIQUETA="${BACKUP_ETIQUETA:+${BACKUP_ETIQUETA}_}"
ARCHIVO="$DIR/promohunt_${ETIQUETA}$(date +%F_%H%M%S).dump"
pg_dump "$DATABASE_URL" --format=custom --no-owner --file="$ARCHIVO"
if [ -n "${BACKUP_PASSPHRASE:-}" ]; then
  gpg --batch --yes --quiet --pinentry-mode loopback --passphrase-fd 3 \
      --symmetric --cipher-algo AES256 --output "$ARCHIVO.gpg" "$ARCHIVO" 3<<<"$BACKUP_PASSPHRASE"
  rm -f "$ARCHIVO"
  ARCHIVO="$ARCHIVO.gpg"
fi
echo "Copia creada: $ARCHIVO ($(du -h "$ARCHIVO" | cut -f1))"
