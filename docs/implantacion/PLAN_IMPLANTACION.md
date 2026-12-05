# Plan de implantación

**Objetivo.** Poner PromoHunt en un entorno accesible por internet, con la base de datos cargada y verificada.

**URL desplegada:** [COMPLETAR]

| Paso | Actividad | Responsable | Criterio de éxito |
|---|---|---|---|
| 1 | Crear el proyecto en Railway con tres servicios: Postgres, backend (`be`) y frontend (`fe`) | [COMPLETAR] | Los tres servicios activos |
| 2 | Variables del backend: `DATABASE_URL`, `FLASK_SECRET_KEY`, `ENVIRONMENT=production`, `CORS_ORIGINS` (URL exacta del frontend, con `https://` y sin `/` final) | [COMPLETAR] | El backend arranca sin errores en los logs |
| 3 | Comando de inicio del backend: `gunicorn wsgi:app --bind 0.0.0.0:$PORT` | [COMPLETAR] | Servicio respondiendo |
| 4 | Cargar el esquema (`be/cargar_esquema.py` o ejecutar `be/descuentos_juegos_postgres.sql` en Railway → Database → Data) | [COMPLETAR] | 14 tablas creadas; `GET /api/categorias` devuelve datos |
| 5 | Variable del frontend `VITE_API_URL` y despliegue (se compila en el build: si cambia, redesplegar) | [COMPLETAR] | El inicio muestra ofertas |
| 6 | Crear el primer administrador: `UPDATE usuario SET rol='admin' WHERE correo='...';` | [COMPLETAR] | Acceso a `/admin` |
| 7 | Pruebas de humo en producción: `BASE_URL=<url> python tests/smoke/smoke_api.py` | [COMPLETAR] | Todas las pruebas en OK |
| 8 | Entrega de URL y manuales al instructor | [COMPLETAR] | Acta o correo con fecha |

## Separación por ambientes

| Ambiente | Base de datos | Configuración |
|---|---|---|
| Desarrollo | Docker Compose (`localhost:5432`) | `be/.env` local |
| Pruebas | `db-test` (`localhost:5433`) | `.env` de pruebas |
| Producción | Postgres de Railway | Variables en Railway, `ENVIRONMENT=production` (cookie `SameSite=None; Secure`) |

## Riesgo conocido

Frontend y backend en dominios distintos de `railway.app`: navegadores que bloquean cookies de terceros (Safari) pueden impedir el inicio de sesión. Solución recomendada: dominio propio con subdominios.
