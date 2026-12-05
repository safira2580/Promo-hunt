# PromoHunt — Estrategia de copias de seguridad y migración de datos

## 1. Qué se respalda

| Elemento | Dónde está | Cómo se respalda | Prioridad |
|---|---|---|---|
| Base de datos `descuentos_juegos` (usuarios, juegos, descuentos, reseñas, favoritos, reembolsos) | PostgreSQL | `pg_dump` (formato custom) | Crítica |
| Archivos de configuración (`.env.prod`) | Servidor | Copia cifrada, **fuera del repositorio** | Alta |
| Código y documentación | GitHub (`safira2580/Promo-hunt`) | Git (ya está versionado) | Media |
| Imágenes de juegos | `fe/src/assets/img` (en el repo) | Git | Media |

## 2. Política

| Parámetro | Valor |
|---|---|
| Frecuencia | Diaria (2:00 a. m.) y siempre **antes** de aplicar una migración o actualizar |
| Retención | 7 diarias + 4 semanales (el script borra los diarios de más de 7 días) |
| Ubicación | Carpeta de respaldos en el equipo de la BD **y** una copia en otro equipo o disco/nube |
| Responsable | Persona encargada del equipo de base de datos |
| Prueba de restauración | Una vez al mes, en una BD de prueba |
| RPO / RTO objetivo | Pérdida máxima 24 h / recuperación en menos de 1 hora |

## 3. Realizar el respaldo

Script: `scripts/backup_db.sh` (Git Bash en Windows, o Linux/macOS). Usa el **usuario de la aplicación**, no el superusuario `postgres`, y la contraseña va en la variable `PGPASSWORD` o en `~/.pgpass` (nunca dentro del script).

```bash
export PGPASSWORD='clave_del_usuario_de_la_app'
DB_HOST=192.168.1.10 DB_USER=promohunt DB_NAME=descuentos_juegos ./scripts/backup_db.sh
```

**Importante:** la versión de `pg_dump` debe ser igual o mayor que la del servidor (`pg_dump --version`). Si el servidor es PostgreSQL 18 o 19, use el `pg_dump` de esa misma instalación.

Con Docker (`docker-compose.prod.yml`):
```bash
docker compose -f docker-compose.prod.yml exec -T db \
  pg_dump -U "$POSTGRES_USER" -Fc "$POSTGRES_DB" > respaldo_$(date +%F).dump
```

## 4. Programación automática
- **Linux:** `crontab -e` → `0 2 * * * cd /ruta/Promo-hunt && ./scripts/backup_db.sh >> backups/backup.log 2>&1`
- **Windows:** Programador de tareas → acción `"C:\Program Files\Git\bin\bash.exe" -lc "cd ~/Promo-hunt && ./scripts/backup_db.sh"`, todos los días a las 2:00.

## 5. Restaurar
```bash
export PGPASSWORD='clave_del_usuario_de_la_app'
./scripts/restore_db.sh backups/promohunt_2026-12-05_0200.dump descuentos_juegos_restaurada
```
El script crea una **BD nueva** y restaura allí; nunca sobrescribe la BD en uso. Después se verifica (`SELECT count(*) FROM juego;`) y, si es correcto, se apunta `DATABASE_URL` a la BD restaurada o se renombra.

## 6. Migración de datos entre equipos o ambientes
1. Respaldar el origen con `backup_db.sh`.
2. Crear la BD vacía en el destino y el usuario de la aplicación.
3. Restaurar con `restore_db.sh`.
4. Aplicar las migraciones que falten, en orden: `be/migrations/001` a `005` (son idempotentes, se pueden repetir).
5. Cambiar `DATABASE_URL` en el backend del destino y comprobar `GET /health/ready`.
6. Ejecutar la lista de humo del plan de implantación.

Para una BD nueva desde cero: `descuentos_juegos_postgres.sql` + migraciones 001–005 (o `be/cargar_esquema.py`).

## 7. Seguridad de los respaldos
Contienen hashes de contraseñas y correos: guardarlos con acceso restringido, no subirlos a GitHub (la carpeta `backups/` está en `.gitignore`) y cifrarlos si salen del equipo.
