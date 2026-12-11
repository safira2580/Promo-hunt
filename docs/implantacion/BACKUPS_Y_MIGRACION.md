# Estrategia de copias de seguridad y migración

## 1. Qué se respalda

| Elemento | Dónde vive | Cómo se respalda |
|---|---|---|
| Base de datos PostgreSQL 17 | Plataforma / Docker | `pg_dump` (`scripts/backup_db.sh`) |
| Código | GitHub (`safira2580/Promo-hunt`) | Repositorio |
| Variables de entorno y secretos | Plataforma / `.env` | Copia cifrada fuera del repositorio. Nunca en Git |
| Imágenes de juegos del frontend | `fe/src` (en el repositorio) | Repositorio |

## 2. Política

| Aspecto | Definición |
|---|---|
| Frecuencia | Diaria (workflow `backup-db.yml`) y antes de cada migración o despliegue |
| Retención | 7 días en GitHub Actions (archivo cifrado `.dump.gpg`); copias mensuales en [COMPLETAR: Drive/otro] |
| Responsable | Ángel Sebastián Sánchez Calderón |
| Prueba de restauración | Antes de la entrega y luego mensual |

## 3. Procedimientos

```bash
# Respaldar
export DATABASE_URL="postgresql://usuario:clave@host:5432/base"
./scripts/backup_db.sh                 # crea backups/promohunt_AAAA-MM-DD_HHMM.dump

# Restaurar en una base destino
export DATABASE_URL_DESTINO="postgresql://usuario:clave@host:5432/base_destino"
./scripts/restore_db.sh backups/promohunt_AAAA-MM-DD_HHMM.dump
```

Si se define `BACKUP_PASSPHRASE`, `backup_db.sh` cifra la copia con AES-256 y deja solo `…dump.gpg`; `restore_db.sh` la descifra con la misma clave. Guarde esa clave fuera del repositorio: sin ella la copia no se puede restaurar.

Para el backup programado, crear dos secretos en GitHub (Settings → Secrets and variables → Actions):

- `DATABASE_URL`: la conexión a la base de Railway, con el formato `postgresql://` (no el de SQLAlchemy `postgresql+psycopg2://`) para `pg_dump`.
- `BACKUP_PASSPHRASE`: la clave para cifrar la copia. Es obligatoria porque el repositorio es público y cualquier persona con cuenta de GitHub puede descargar los artefactos de Actions; sin ella el workflow se detiene sin subir nada.

El workflow corre todos los días a las 07:00 UTC y también se puede lanzar a mano en Actions → «Backup de la base de datos» → Run workflow. Hasta el 10/12/2026 fallaba siempre al instalar el cliente de PostgreSQL (la imagen nueva de GitHub ya no trae `apt-key`); se corrigió fijando `ubuntu-24.04` e instalando la llave del repositorio con `signed-by`.

## 4. Registro de prueba de restauración

| Fecha | Archivo | Base destino | Duración | Resultado |
|---|---|---|---|---|
| 10/12/2026 | `promohunt_2026-12-10_2342.dump` (60 KB) | `promohunt_restaurada`, PostgreSQL 16 en local, desde la base con el esquema, las migraciones 001 a 005 y los datos semilla | Copia 0,1 s · restauración 0,1 s | ✅ Las 17 tablas y las 59 restricciones coinciden con el origen (122 filas en total) |
| 10/12/2026 | `promohunt_2026-12-10_2346.dump.gpg` (16 KB, cifrada) | `promohunt_restaurada`, la misma base local | Copia 1,4 s · restauración 0,2 s | ✅ Se descifró y restauró; 122 filas, igual que el origen |

Pendiente: repetir la prueba con una copia real de producción cuando el workflow genere la primera (`pg_dump` 17 contra la base de Railway).

## 5. Migración de datos y esquema

- **Cambios de esquema:** migraciones versionadas con Alembic (`be/alembic`, `be/migrations`). Se aplican con `python aplicar_migraciones.py` desde `be/` (ejecuta los .sql de `be/migrations`); Alembic está configurado pero no tiene versiones.
- **Base nueva:** aplicar migraciones y, si hace falta, `be/cargar_esquema.py` / `be/descuentos_juegos_postgres.sql`.
- **Datos de demostración:** `be/sembrar_resenas_demo.py`, `llenar_resenas_steam.py`, `llenar_urls_juegos.py`.
- **Cambio de plataforma:** `backup_db.sh` en el origen, `restore_db.sh` en el destino, actualizar `DATABASE_URL` y volver a desplegar.

---

Tablas de este documento en Excel: [BACKUPS_Y_MIGRACION-tablas.xlsx](BACKUPS_Y_MIGRACION-tablas.xlsx)
