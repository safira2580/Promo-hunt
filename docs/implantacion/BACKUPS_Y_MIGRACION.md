# Estrategia de copias de seguridad y migración

## 1. Qué se respalda

| Elemento | Dónde vive | Cómo se respalda |
|---|---|---|
| Base de datos PostgreSQL | Railway / Docker | `pg_dump` (script `scripts/backup_db.sh`) |
| Código | GitHub | Repositorio `safira2580/Promo-hunt` |
| Variables de entorno | Railway / `.env` | Copia cifrada fuera del repositorio. Nunca en Git |

## 2. Política

| Aspecto | Definición |
|---|---|
| Frecuencia | Diaria (workflow `backup-db.yml`) y antes de cualquier cambio de esquema |
| Retención | 7 días en GitHub Actions (artefactos); copias manuales mensuales en [COMPLETAR: Drive/otro] |
| Responsable | [COMPLETAR] |
| Prueba de restauración | Mensual y antes de la entrega |

## 3. Procedimientos

```bash
# Respaldar (usa DATABASE_URL)
export DATABASE_URL="postgresql://usuario:clave@host:5432/base"
./scripts/backup_db.sh                # crea backups/promohunt_AAAA-MM-DD_HHMM.dump

# Restaurar en una base destino
export DATABASE_URL_DESTINO="postgresql://usuario:clave@host:5432/base_destino"
./scripts/restore_db.sh backups/promohunt_AAAA-MM-DD_HHMM.dump
```

Para el backup programado, crear el secreto `DATABASE_URL` en GitHub: Settings → Secrets and variables → Actions.

## 4. Registro de prueba de restauración

| Fecha | Archivo restaurado | Base destino | Duración | Resultado |
|---|---|---|---|---|
| [COMPLETAR] | [COMPLETAR] | [COMPLETAR] | [COMPLETAR] | [COMPLETAR] |

## 5. Migración de datos

- **Esquema inicial en una base nueva:** `be/cargar_esquema.py` con `DATABASE_URL` hacia la base destino, o ejecutar `be/descuentos_juegos_postgres.sql`.
- **Cambios de esquema (backend FastAPI):** migraciones con Alembic (`be/alembic/`).
- **Cambio de plataforma de despliegue:** `backup_db.sh` en el origen, `restore_db.sh` en el destino, actualizar `DATABASE_URL` y volver a desplegar.
