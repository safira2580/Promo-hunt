#!/usr/bin/env bash
# Aplica las migraciones con una copia de seguridad automática antes y después.
# Uso: DATABASE_URL=postgresql://... ./scripts/migrar_con_backup.sh [directorio]
#   1. Copia pre-migracion-auto
#   2. python be/aplicar_migraciones.py
#   3. Copia post-migracion-auto
# Si la migración falla, se detiene y la copia "pre" queda para restaurar con restore_db.sh.
set -euo pipefail
: "${DATABASE_URL:?Defina DATABASE_URL}"
DIR="${1:-backups}"
RAIZ="$(cd "$(dirname "$0")/.." && pwd)"
PY="${PYTHON:-python3}"

echo "== 1/3 Copia antes de migrar"
BACKUP_ETIQUETA=pre-migracion-auto bash "$RAIZ/scripts/backup_db.sh" "$DIR"

echo "== 2/3 Migraciones"
if ! (cd "$RAIZ/be" && "$PY" aplicar_migraciones.py); then
  echo "La migración falló. Restaure la copia pre-migracion-auto con scripts/restore_db.sh." >&2
  exit 1
fi

echo "== 3/3 Copia después de migrar"
BACKUP_ETIQUETA=post-migracion-auto bash "$RAIZ/scripts/backup_db.sh" "$DIR"
echo "Listo: copias pre y post en $DIR"
