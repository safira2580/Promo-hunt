# PromoHunt — Manual técnico (instalación, despliegue y mantenimiento)

**Versión 2.0 (FastAPI + JWT)** · Reemplaza al manual técnico 1.0 (versión Flask). Dirigido a soporte técnico.
Repositorio: https://github.com/safira2580/Promo-hunt

## 1. Arquitectura

```
Navegador (React 19 + Vite + TypeScript)  →  API REST (FastAPI, /api/v1)  →  PostgreSQL 17
```
- **Frontend:** `fe/` — React 19, React Router 7, Vite. En producción lo sirve nginx.
- **Backend:** `be/app/` — FastAPI en capas (`routers` → `services` → `models`/`schemas`), SQLAlchemy 2, Alembic, JWT (PyJWT), bcrypt.
- **Base de datos:** PostgreSQL 17, esquema `be/descuentos_juegos_postgres.sql` + migraciones `be/migrations/001–005`.
- **Autenticación:** el login devuelve `access_token` y `refresh_token`; el frontend envía `Authorization: Bearer <token>`. (Ya no se usan cookies de sesión.)
- **Roles:** `usuario` y `admin` (columna `usuario.rol`). Las rutas `/api/v1/admin/...` exigen `admin` (403 si no).

| Capa | Tecnología |
|---|---|
| Frontend | React 19, TypeScript, Vite 8, React Router 7, react-icons |
| Backend | Python 3.12, FastAPI, SQLAlchemy 2, Alembic, PyJWT, bcrypt (passlib), uvicorn |
| BD | PostgreSQL 17 |
| Correo (recuperar contraseña) | Resend (`RESEND_API_KEY`); en desarrollo se imprime el enlace en consola |
| Contenedores | Docker Compose (desarrollo y producción) |
| Calidad | ruff, pytest, oxlint, pip-audit, npm audit, GitHub Actions |

## 2. Variables de entorno

| Variable | Dónde | Descripción |
|---|---|---|
| `DATABASE_URL` | backend | `postgresql://usuario:clave@host:5432/descuentos_juegos` |
| `SECRET_KEY` | backend | Mínimo 32 caracteres. En `production` el backend se niega a arrancar con una clave débil |
| `ENVIRONMENT` | backend | `development` o `production` |
| `CORS_ORIGINS` | backend | Origen exacto del frontend (`http://IP:3000`, sin `/` final; varios separados por coma) |
| `FRONTEND_URL` | backend | URL pública del frontend (se usa en el enlace de recuperar contraseña) |
| `RESEND_API_KEY` | backend | Clave para enviar correos de recuperación |
| `ACCESS_TOKEN_EXPIRE_MINUTES`, `REFRESH_TOKEN_EXPIRE_DAYS` | backend | Duración de los tokens (30 min / 7 días por defecto) |
| `BCRYPT_ROUNDS`, `DB_POOL_SIZE`, `DB_MAX_OVERFLOW`, `WEB_CONCURRENCY` | backend | Rendimiento |
| `VITE_API_URL` | frontend | URL de la API. **Se fija al compilar**; si cambia, recompilar. Vacío = mismo origen |
| `DEV_API_PROXY` | frontend (desarrollo) | Destino del proxy de Vite (`http://localhost:8000`) |

Plantillas: `be/.env.example`, `.env.prod.example`, `fe/.env.development`, `fe/.env.production`. **Nunca** subir `.env` ni `.env.prod`.

## 3. Instalación para desarrollo

```bash
git clone https://github.com/safira2580/Promo-hunt.git && cd Promo-hunt
docker compose up -d                 # PostgreSQL :5432, BD de pruebas :5433, Mailpit :8025

cd be
python3 -m venv .venv && source .venv/bin/activate     # Windows (Git Bash): source .venv/Scripts/activate
pip install -r requirements.txt
cp .env.example .env
python ../scripts/aplicar_todas_migraciones.py          # ver §4 (con DATABASE_URL definido)
uvicorn app.main:app --reload                           # http://localhost:8000/docs

cd ../fe && npm install && npm run dev                  # http://localhost:5173
```

## 4. Base de datos y migraciones (importante)

Orden correcto para una BD nueva: **esquema → 001 → 002 → 003 → 004 → 005**.

| Archivo | Contenido |
|---|---|
| `descuentos_juegos_postgres.sql` | Tablas y datos iniciales |
| `001_integridad_referencial.sql` | FK con `ON DELETE` (CASCADE / SET NULL / RESTRICT) y `CHECK` de dominio |
| `002_favoritos_reembolsos.sql` | Tablas `favorito` y `reembolso` |
| `003_url_juego.sql` | Enlace directo al juego en cada tienda |
| `004_calificacion_tienda.sql` | Calificación por tienda (0–5) |
| `005_resenas_like_steam.sql` | Votos positivos/negativos (Steam) |

> ⚠ `docker compose` solo aplica el esquema y la 001, y `be/aplicar_migraciones.py` solo aplica 003–005. **La 002 no se aplica sola**: sin ella, favoritos y reembolsos fallan. Use `scripts/aplicar_todas_migraciones.py` (aplica 001–005; son idempotentes).

Cargar el esquema en una BD remota: `DATABASE_URL="postgresql://..." python be/cargar_esquema.py`.

Crear un administrador (después de registrar la cuenta desde la pantalla de registro):
```sql
UPDATE usuario SET rol = 'admin' WHERE correo = 'correo@ejemplo.com';
```
Dar de baja un usuario: poner `is_active = false`.

## 5. Despliegue en producción

### Opción A — Docker Compose (un solo servidor)
```bash
cp .env.prod.example .env.prod      # completar: POSTGRES_PASSWORD, SECRET_KEY (64 hex), CORS_ORIGINS, WEB_PORT
docker compose -f docker-compose.prod.yml --env-file .env.prod up -d --build
```
Solo se expone el puerto del frontend (nginx); BD y API quedan en la red interna y nginx reenvía `/api` a la API (mismo origen, sin CORS). Comprobar: `http://SERVIDOR/` y el healthcheck de la API (`/health/ready`).
Después del primer arranque ejecute las migraciones 002–005 (§4) contra esa BD.

### Opción B — 3 equipos en red local (BD, backend, frontend)
| Equipo | Qué corre | Comando / ajuste |
|---|---|---|
| 1 — Base de datos | PostgreSQL | Crear BD y usuario de la app; permitir conexiones de la LAN (`listen_addresses` y regla en `pg_hba.conf`); abrir el puerto 5432 en el firewall; aplicar esquema + migraciones |
| 2 — Backend | FastAPI | `DATABASE_URL=postgresql://usuario:clave@IP_BD:5432/descuentos_juegos`, `CORS_ORIGINS=http://IP_FRONT:3000`, `uvicorn app.main:app --host 0.0.0.0 --port 8000` |
| 3 — Frontend | React compilado | `VITE_API_URL=http://IP_BACKEND:8000` → `npm run build` → servir `fe/dist` en el puerto 3000 (p. ej. `npx serve -s dist -l 3000`) |

Problemas típicos: el frontend carga pero no hay datos → revise `CORS_ORIGINS` y `VITE_API_URL`; la API no conecta → firewall del equipo 1 y `pg_hba.conf`.

### Opción C — Nube (Railway u otra)
Servicios separados: PostgreSQL gestionado, backend (`be/Dockerfile`, variables de §2) y frontend (`fe/Dockerfile.railway`, con `VITE_API_URL`). Si el frontend y la API están en dominios distintos, `CORS_ORIGINS` debe contener la URL exacta del frontend (con `https://`, sin `/` final). Cargue el esquema con `cargar_esquema.py` y las migraciones con `aplicar_todas_migraciones.py` usando la URL pública de la BD.

## 6. API (resumen) — prefijo `/api/v1`

| Método | Ruta | Acceso |
|---|---|---|
| POST | `/auth/register`, `/auth/login` | Público |
| GET | `/auth/me` | Token |
| POST | `/auth/recuperar-password`, `/auth/restablecer-password` · GET `/auth/validar-token-reset` | Público |
| GET | `/juegos` (`?categoria=`, `?buscar=`), `/juegos/{id}`, `/categorias`, `/juegos-lista` | Público |
| GET/POST | `/resenas`, `/resenas/mejores`, `/juegos/{id}/resenas` | Lectura pública; crear con token |
| GET/POST/DELETE | `/favoritos`, `/favoritos/{id_juego}` | Token |
| GET/POST | `/reembolsos` | Token |
| GET/PUT | `/usuario/perfil`, `/usuario/editar` | Token |
| GET/POST/PUT/DELETE | `/admin/{juegos, descuentos, desarrolladores, generos, categorias, resenas}` | Solo `admin` |
| GET | `/health`, `/health/ready` | Público (monitoreo) |

Documentación interactiva: `http://HOST:8000/docs`. Las respuestas de error tienen la forma `{"ok": false, "detail": "...", "mensaje": "..."}`. Códigos: 200/201 éxito, 401 sin sesión, 403 sin permisos, 404 no encontrado, 409 conflicto con otros datos (FK), 422 datos inválidos.

## 7. Modelo de datos
Tablas principales: `usuario`, `juego`, `categoria`, `genero`, `desarrollador`, `plataforma`, `descuento`, `resena`, `favorito`, `reembolso`, `calificacion_tienda`; además `wishlist`, `alerta`, `historial_precios`, `venta`, `noticia`, `crossplay` (existen en el esquema, sin rutas activas). Diagramas: `docs/diagramas/` (MER, clases, casos de uso). Regla: un juego tiene a lo sumo un descuento por plataforma; `usuario.correo` es único.

## 8. Operación y mantenimiento
- **Monitoreo:** `GET /health` (proceso vivo) y `GET /health/ready` (conexión a la BD; 503 si falla).
- **Respaldos:** ver `docs/despliegue/estrategia-backups.md`.
- **Pruebas:** `cd be && docker compose up -d db-test && pytest --cov=app` · `ruff check app` · `cd fe && npm run lint && npm run build`.
- **CI:** `.github/workflows/ci.yml` (lint, pruebas con cobertura ≥ 85 %, auditoría de dependencias).
- **Seguridad:** contraseñas con bcrypt; consultas parametrizadas; validación Pydantic; roles verificados en el backend.

## 9. Solución de problemas

| Síntoma | Causa probable | Solución |
|---|---|---|
| "No se pudo conectar con el servidor" | API caída o `VITE_API_URL` incorrecta | Revisar `/health` y recompilar el frontend si cambió la URL |
| Error de CORS en la consola | `CORS_ORIGINS` no coincide | Poner el origen exacto del frontend |
| Favoritos o reembolsos dan error | Falta la migración 002 | `python scripts/aplicar_todas_migraciones.py` |
| La API no arranca en `production` | `SECRET_KEY` débil | Generar con `python3 -c "import secrets;print(secrets.token_hex(32))"` |
| No llega el correo de recuperación | Falta `RESEND_API_KEY` | Configurarla; sin ella el enlace solo se imprime en el log |
| 401 repentino | Token vencido (30 min) | Volver a iniciar sesión |

## 10. Soporte y niveles de servicio
| Nivel | Responsable | Alcance | Respuesta sugerida |
|---|---|---|---|
| 1 | Mesa de ayuda | Dudas de uso, acceso, errores de captura | 1 día hábil |
| 2 | Soporte técnico | Fallas de frontend/backend, datos incorrectos | 2 días hábiles |
| 3 | Desarrollo | Código, base de datos, despliegue | 5 días hábiles |

Contacto: Felipe Maradey · juanfelipemaradey898@gmail.com · 304 682 9643. Horario: lunes a viernes, 8:00 a. m. – 5:00 p. m. (Colombia). Los casos se registran con fecha de solicitud, fecha de solución e intervenciones.
