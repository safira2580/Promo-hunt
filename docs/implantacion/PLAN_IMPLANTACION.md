# Plan de implantación

**Objetivo.** Poner PromoHunt (frontend React, API FastAPI y PostgreSQL) en un entorno accesible por internet y verificar que funciona.

**URL desplegada:** https://promo-hunt-production.up.railway.app (API: https://lucky-unity-production-fb8a.up.railway.app) · **Plataforma:** Railway

## Componentes

| Componente | Origen | Notas |
|---|---|---|
| Base de datos | PostgreSQL 18.7 en Railway (17 en el Docker local) | Servicio gestionado de la plataforma o `docker-compose.prod.yml` |
| Backend | `be/Dockerfile` (FastAPI + uvicorn) | Variables en `be/.env.example` |
| Frontend | `fe/Dockerfile` o `fe/Dockerfile.railway` | `VITE_API_URL` se fija al compilar |

## Pasos

| Paso | Actividad | Responsable | Criterio de éxito |
|---|---|---|---|
| 1 | Crear los servicios (base de datos, backend, frontend) en la plataforma | Juan Felipe Maradey Navarro | Los tres servicios activos |
| 2 | Configurar las variables del backend: `DATABASE_URL` (conexión a la base), `SECRET_KEY`, `CORS_ORIGINS` (URL del frontend), `ENVIRONMENT=production` y, para el correo de recuperación de contraseña, `RESEND_API_KEY`, `EMAIL_FROM` y `FRONTEND_URL` (para el enlace del correo) | Juan Sebastián Aguilar García | El backend arranca sin errores |
| 3 | Aplicar migraciones con `python aplicar_migraciones.py` desde `be/` (el Dockerfile no migra al arrancar), con copia antes y después: `./scripts/migrar_con_backup.sh` | Ángel Sebastián Sánchez Calderón | Tablas creadas y migraciones 003 a 006 en OK |
| 4 | Cargar datos iniciales si la base está vacía: `be/descuentos_juegos_postgres.sql` (catálogo de 72 juegos) y luego las migraciones | Ángel Sebastián Sánchez Calderón | `GET /api/v1/categorias` devuelve datos |
| 5 | Configurar `VITE_API_URL` con la URL del backend y desplegar el frontend | Juan Felipe Maradey Navarro | El inicio muestra ofertas |
| 6 | Crear el primer administrador: `UPDATE usuario SET rol='admin' WHERE correo='...';` | Juan Sebastián Aguilar García | Acceso al panel de administración |
| 7 | Pruebas de humo: `BASE_URL=<url del backend> python tests/smoke/smoke_api.py` | Ángel Sebastián Sánchez Calderón | Todas las pruebas en OK |
| 8 | Entrega de URL, manuales y credenciales de prueba al instructor | Óscar Fabián Avellaneda Sandoval | Acta o correo con fecha |

## Separación por ambientes

| Ambiente | Base de datos | Configuración |
|---|---|---|
| Desarrollo | `db` de `docker-compose.yml` (`:5432`) y Mailpit (`:8025`) para correos | `be/.env` local |
| Pruebas / CI | `db-test` (`:5433`) | Variables del workflow `ci.yml` |
| Producción | Base gestionada | Variables de la plataforma; `docker-compose.prod.yml` o servicios de la plataforma |

## Plan de reversa

Antes de cada despliegue, copia de la base (`scripts/backup_db.sh`); si hay migraciones, usar `scripts/migrar_con_backup.sh`, que deja copias pre y post. Si falla: volver a la imagen o commit anterior en Railway y, si hubo migraciones, restaurar la copia pre (`scripts/restore_db.sh`). El paso a paso está en el [Manual de backups](Manual-de-backups-PromoHunt.pdf).

---

Tablas de este documento en Excel: [PLAN_IMPLANTACION-tablas.xlsx](PLAN_IMPLANTACION-tablas.xlsx)
