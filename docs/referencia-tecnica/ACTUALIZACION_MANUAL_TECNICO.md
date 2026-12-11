# Qué corregir en el Manual técnico (versión Flask → FastAPI)

El manual técnico original describe el backend Flask. El sistema actual es FastAPI. Aplique estos cambios en el documento Word/PDF antes de entregarlo.

| Sección del manual | Dice (obsoleto) | Debe decir |
|---|---|---|
| 1. Alcance (límites) | «Las tablas alerta, wishlist, venta, noticia e historial_precios no tienen rutas» | Actualizar con lo que exponen los routers: hay favoritos, reseñas, reembolsos y recuperación de contraseña. Siguen sin rutas las tablas `alerta`, `wishlist`, `venta`, `noticia` e `historial_precios` |
| 2. Procesos | Solo catálogo, sesión, perfil y admin | Agregar: favoritos, reseñas, reembolsos, tarjetas de regalo y recuperación de contraseña |
| 3.3 Secuencia: inicio de sesión | Guarda `id_usuario` en cookie de sesión | El servidor valida credenciales (bcrypt) y devuelve un **JWT**; el cliente lo envía como `Authorization: Bearer` |
| 3.3 Secuencia: alta por admin | `verificar_admin()` devuelve 403 | Dependencia de rol en `be/app/dependencies.py`; 403 si no es admin |
| 3.4 Arquitectura / despliegue | Navegador → Flask → PostgreSQL; Railway | Navegador (React + Vite) → API FastAPI (`/api/v1`) → PostgreSQL 17. Contenedores Docker (`be/Dockerfile`, `fe/Dockerfile`, `fe/Dockerfile.railway`, `docker-compose.prod.yml`). Producción en Railway: frontend en https://promo-hunt-production.up.railway.app y API en https://lucky-unity-production-fb8a.up.railway.app |
| 4. Administración de usuarios | Cookie de sesión; `verificar_admin()` | JWT; rol en `usuario.rol`; registro `POST /api/v1/auth/register`; edición `PUT /api/v1/usuario/editar` |
| 6. Plataforma | «Backend activo: Flask; en migración: FastAPI» | Backend: Python 3.12, FastAPI, SQLAlchemy 2, Alembic, JWT (PyJWT), bcrypt, pydantic-settings. Pruebas: pytest, httpx. Rendimiento: Locust (`perf/locustfile.py`) |
| 6. Instalación para desarrollo | `python app.py`, puerto 5000 | `cd be && python -m venv .venv && pip install -r requirements.txt && cp .env.example .env && uvicorn app.main:app --reload` (puerto 8000, Swagger en `/docs`) |
| 6. Despliegue | `gunicorn wsgi:app`, cookie SameSite=None | Imagen Docker del backend y del frontend; migraciones con `python aplicar_migraciones.py` desde `be/` (aplica los .sql de `be/migrations`; Alembic está configurado pero sin versiones y el Dockerfile no migra al arrancar); `VITE_API_URL` apunta al backend |
| 7. API del backend | Rutas `/api/...` de Flask | Ver `docs/referencia-tecnica/api-endpoints.md` |
| 7. Convenciones | Mensajes en la clave `mensaje` | **[VERIFICAR]** formato de errores de FastAPI (`detail`) en `app/errors.py` |
| 7. Deuda técnica | Contraseñas en texto plano; sin recuperación; cookies entre dominios; migración incompleta | **Resueltas:** bcrypt, recuperación de contraseña por correo, JWT sin cookies, un solo backend. **Vigentes:** 10 advertencias del lint del frontend (`set-state-in-effect`, `immutability`); la compra dentro de la app se revirtió (PR #19 y #22) y queda «Ver oferta», que abre la tienda del juego (`JuegoDetalle.tsx`); tablas sin rutas |
| 8. ANS | Sin cambios | Sin cambios |

---

Tablas de este documento en Excel: [ACTUALIZACION_MANUAL_TECNICO-tablas.xlsx](ACTUALIZACION_MANUAL_TECNICO-tablas.xlsx)
