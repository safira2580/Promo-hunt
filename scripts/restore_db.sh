#!/usr/bin/env bash
# Restaura una copia (.dump o .dump.gpg) en la base indicada por DATABASE_URL_DESTINO.
# Uso: DATABASE_URL_DESTINO=postgresql://... ./scripts/restore_db.sh archivo.dump
#      Para un .dump.gpg defina también BACKUP_PASSPHRASE.
set -euo pipefail
: "${DATABASE_URL_DESTINO:?Defina DATABASE_URL_DESTINO}"
ARCHIVO="${1:?Indique el archivo .dump o .dump.gpg}"
[ -f "$ARCHIVO" ] || { echo "No existe: $ARCHIVO"; exit 1; }
if [[ "$ARCHIVO" == *.gpg ]]; then
  : "${BACKUP_PASSPHRASE:?Defina BACKUP_PASSPHRASE para descifrar la copia}"
  TMP="$(mktemp --suffix=.dump)"
  trap 'rm -f "$TMP"' EXIT
  gpg --batch --yes --quiet --pinentry-mode loopback --passphrase-fd 3 \
      --decrypt --output "$TMP" "$ARCHIVO" 3<<<"$BACKUP_PASSPHRASE"
  ARCHIVO_DUMP="$TMP"
else
  ARCHIVO_DUMP="$ARCHIVO"
fi
echo "Restaurando $ARCHIVO ..."
pg_restore --clean --if-exists --no-owner --dbname="$DATABASE_URL_DESTINO" "$ARCHIVO_DUMP"
echo "Restauración terminada."
