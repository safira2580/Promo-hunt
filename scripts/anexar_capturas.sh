#!/usr/bin/env bash
# Agrega al final del manual de usuario todas las imágenes de docs/manual-usuario/img.
# Uso (desde la raíz del repo): ./scripts/anexar_capturas.sh
set -euo pipefail
DIR="docs/manual-usuario"
MANUAL="$DIR/MANUAL_USUARIO.md"
[ -f "$MANUAL" ] || { echo "No existe $MANUAL"; exit 1; }
[ -d "$DIR/img" ] || { echo "No existe $DIR/img"; exit 1; }

# Quitar un anexo previo para poder ejecutar el script varias veces
sed -i '/^<!-- ANEXO_CAPTURAS -->/,$d' "$MANUAL"
{
  echo "<!-- ANEXO_CAPTURAS -->"
  echo
  echo "## Anexo: capturas del sistema"
  echo
  echo "Reemplace cada descripción por una frase que explique la pantalla."
  echo
  find "$DIR/img" -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' \) | sort | while read -r f; do
    nombre="$(basename "$f")"
    ruta="img/${f#"$DIR"/img/}"
    ruta="${ruta// /%20}"
    echo "### ${nombre%.*}"
    echo
    echo "![${nombre%.*}]($ruta)"
    echo
    echo "[COMPLETAR descripción]"
    echo
  done
} >> "$MANUAL"
echo "Anexo generado con $(find "$DIR/img" -type f | wc -l) archivos."
