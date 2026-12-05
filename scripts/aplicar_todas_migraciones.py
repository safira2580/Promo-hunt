"""
Aplica TODAS las migraciones de be/migrations/ en orden (001 a 005).
Son idempotentes: se pueden ejecutar varias veces sin error.

Uso (Git Bash), desde la carpeta be/:
    DATABASE_URL="postgresql://usuario:clave@host:5432/descuentos_juegos" \
        python ../scripts/aplicar_todas_migraciones.py

Nota: be/aplicar_migraciones.py solo aplica 003-005; esta versión también aplica
001 (integridad referencial) y 002 (tablas favorito y reembolso).
"""
import os
import sys
from pathlib import Path

import psycopg2

url = os.getenv("DATABASE_URL")
if not url:
    sys.exit("Define DATABASE_URL con la URL de PostgreSQL.")

carpeta = Path(__file__).resolve().parent.parent / "be" / "migrations"
if not carpeta.exists():
    carpeta = Path.cwd() / "migrations"

archivos = sorted(carpeta.glob("[0-9][0-9][0-9]_*.sql"))
if not archivos:
    sys.exit(f"No se encontraron migraciones en {carpeta}")

with psycopg2.connect(url, client_encoding="UTF8") as conn:
    with conn.cursor() as cur:
        for archivo in archivos:
            cur.execute(archivo.read_text(encoding="utf-8"))
            print("OK ", archivo.name)
print("Migraciones aplicadas.")
