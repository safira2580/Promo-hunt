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
| Retención | 7 días en GitHub Actions; copias mensuales en [COMPLETAR: Drive/otro] |
| Responsable | [COMPLETAR] |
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

Para el backup programado, crear el secreto `DATABASE_URL` en GitHub (Settings → Secrets and variables → Actions). Recuerde que `DATABASE_URL` debe tener el formato `postgresql://` (no el de SQLAlchemy `postgresql+psycopg2://`) para `pg_dump`.

## 4. Registro de prueba de restauración

| Fecha | Archivo | Base destino | Duración | Resultado |
|---|---|---|---|---|
| [COMPLETAR] | [COMPLETAR] | [COMPLETAR] | [COMPLETAR] | [COMPLETAR] |

## 5. Migración de datos y esquema

- **Cambios de esquema:** migraciones versionadas con Alembic (`be/alembic`, `be/migrations`). Aplicar con `alembic upgrade head` o `python aplicar_migraciones.py` **[VERIFICAR cuál usa el equipo]**.
- **Base nueva:** aplicar migraciones y, si hace falta, `be/cargar_esquema.py` / `be/descuentos_juegos_postgres.sql`.
- **Datos de demostración:** `be/sembrar_resenas_demo.py`, `llenar_resenas_steam.py`, `llenar_urls_juegos.py`.
- **Cambio de plataforma:** `backup_db.sh` en el origen, `restore_db.sh` en el destino, actualizar `DATABASE_URL` y volver a desplegar.

---

Tablas de este documento en Excel: [BACKUPS_Y_MIGRACION-tablas.xlsx](BACKUPS_Y_MIGRACION-tablas.xlsx)
