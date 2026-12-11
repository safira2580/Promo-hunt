# Plan de implantación

**Objetivo.** Poner PromoHunt (frontend React, API FastAPI y PostgreSQL) en un entorno accesible por internet y verificar que funciona.

**URL desplegada:** https://promo-hunt-production.up.railway.app (API: https://lucky-unity-production-fb8a.up.railway.app) · **Plataforma:** Railway

## Componentes

| Componente | Origen | Notas |
|---|---|---|
| Base de datos | PostgreSQL 17 | Servicio gestionado de la plataforma o `docker-compose.prod.yml` |
| Backend | `be/Dockerfile` (FastAPI + uvicorn) | Variables en `be/.env.example` |
| Frontend | `fe/Dockerfile` o `fe/Dockerfile.railway` | `VITE_API_URL` se fija al compilar |

## Pasos

| Paso | Actividad | Responsable | Criterio de éxito |
|---|---|---|---|
| 1 | Crear los servicios (base de datos, backend, frontend) en la plataforma | [COMPLETAR] | Los tres servicios activos |
| 2 | Configurar las variables del backend: conexión a la base de datos, `SECRET_KEY`, origen permitido (CORS) y datos del correo para recuperación de contraseña **[VERIFICAR nombres en `be/.env.example` y `app/config.py`]** | [COMPLETAR] | El backend arranca sin errores |
| 3 | Aplicar migraciones: `alembic upgrade head` o `python aplicar_migraciones.py` **[VERIFICAR cuál usa el Dockerfile]** | [COMPLETAR] | Tablas creadas |
| 4 | Cargar datos iniciales si hace falta (`cargar_esquema.py`, `descuentos_juegos_postgres.sql`) | [COMPLETAR] | `GET /api/v1/categorias` devuelve datos |
| 5 | Configurar `VITE_API_URL` con la URL del backend y desplegar el frontend | [COMPLETAR] | El inicio muestra ofertas |
| 6 | Crear el primer administrador: `UPDATE usuario SET rol='admin' WHERE correo='...';` | [COMPLETAR] | Acceso al panel de administración |
| 7 | Pruebas de humo: `BASE_URL=<url del backend> python tests/smoke/smoke_api.py` | [COMPLETAR] | Todas las pruebas en OK |
| 8 | Entrega de URL, manuales y credenciales de prueba al instructor | [COMPLETAR] | Acta o correo con fecha |

## Separación por ambientes

| Ambiente | Base de datos | Configuración |
|---|---|---|
| Desarrollo | `db` de `docker-compose.yml` (`:5432`) y Mailpit (`:8025`) para correos | `be/.env` local |
| Pruebas / CI | `db-test` (`:5433`) | Variables del workflow `ci.yml` |
| Producción | Base gestionada | Variables de la plataforma; `docker-compose.prod.yml` o servicios de la plataforma |

## Plan de reversa

Antes de cada despliegue, copia de la base (`scripts/backup_db.sh`). Si falla: volver a la imagen/commit anterior y, si hubo migraciones, restaurar la copia (`scripts/restore_db.sh`).

---

Tablas de este documento en Excel: [PLAN_IMPLANTACION-tablas.xlsx](PLAN_IMPLANTACION-tablas.xlsx)
