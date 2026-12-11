import os, sys
from pathlib import Path
import psycopg2
url = os.getenv("DATABASE_URL")
if not url or "TU_DATABASE_URL" in url:
    sys.exit("Define DATABASE_URL con la URL real de Postgres.")
carpeta = Path(__file__).parent / "migrations"
with psycopg2.connect(url, client_encoding="UTF8") as conn:
    with conn.cursor() as cur:
        # Desde la 003 en adelante, en orden. Toda migración nueva debe ser idempotente
        # (IF NOT EXISTS, etc.), porque este script las vuelve a aplicar todas cada vez.
        for archivo in sorted(p for p in carpeta.glob("*.sql") if p.name >= "003"):
            cur.execute(archivo.read_text(encoding="utf-8"))
            print("OK ", archivo.name)
print("Migraciones aplicadas.")
