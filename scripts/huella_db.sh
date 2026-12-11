#!/usr/bin/env bash
# Imprime una "huella" (hash SHA-256) del contenido de la base: estructura + datos de todas las tablas.
# Si la huella cambia entre dos revisiones, alguien cambió algo (un dato desde el panel, una migración...).
# No depende del orden físico de las filas ni de comentarios del volcado.
# Uso: DATABASE_URL=postgresql://... ./scripts/huella_db.sh
set -euo pipefail
: "${DATABASE_URL:?Defina DATABASE_URL}"

# Estructura: volcado sin datos, sin comentarios ni las líneas \restrict (cambian en cada volcado)
estructura=$(pg_dump "$DATABASE_URL" --schema-only --no-owner --no-privileges \
  | grep -v -e '^--' -e '^\\restrict' -e '^\\unrestrict' -e '^$' | sha256sum | cut -d' ' -f1)

# Datos: un md5 por tabla de todas sus filas ordenadas
consulta=$(psql "$DATABASE_URL" -X -At -c "
  SELECT string_agg(
    format('SELECT %L || '':'' || coalesce(md5(string_agg(t::text, ''|'' ORDER BY t::text)), ''vacia'') FROM public.%I t',
           table_name, table_name),
    ' UNION ALL ' ORDER BY table_name)
  FROM information_schema.tables
  WHERE table_schema = 'public' AND table_type = 'BASE TABLE'")
datos=$(psql "$DATABASE_URL" -X -At -c "$consulta" | sort | sha256sum | cut -d' ' -f1)

echo -n "$estructura$datos" | sha256sum | cut -c1-16
