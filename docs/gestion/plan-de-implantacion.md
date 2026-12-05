# PromoHunt — Plan de implantación

**Objetivo:** poner PromoHunt a disposición de los usuarios en un entorno distinto al equipo de desarrollo, de forma repetible y con una vía de retorno.
**Alcance:** base de datos PostgreSQL 17, API FastAPI, frontend React servido por nginx.

## 1. Entornos

| Entorno | Para qué | Cómo se levanta | Configuración |
|---|---|---|---|
| Desarrollo | Programar y probar | `docker compose up -d` + `uvicorn` + `npm run dev` | `be/.env`, `fe/.env.development` |
| Pruebas / CI | Pruebas automáticas | GitHub Actions (`ci.yml`), BD `db-test` (puerto 5433) | Variables del workflow |
| Producción / staging | Uso real | `docker compose -f docker-compose.prod.yml --env-file .env.prod up -d --build` **o** 3 equipos en LAN (ver manual técnico) | `.env.prod` (nunca en el repositorio) |

## 2. Secuencia de actividades

| # | Actividad | Responsable (propuesto — ajustar) | Criterio de éxito |
|---|---|---|---|
| 1 | Congelar versión: rama `main` con CI en verde y etiqueta `v1.0` | Ángel Sánchez | CI verde; etiqueta creada |
| 2 | Preparar servidor/equipos (Docker o PostgreSQL + Python 3.12 + Node 22) | Sebastián Aguilar | `docker --version` / `python --version` responden |
| 3 | Crear `.env.prod` con secretos nuevos (`SECRET_KEY` de 64 hex, clave de BD, `CORS_ORIGINS`, `FRONTEND_URL`, `RESEND_API_KEY`) | Felipe Maradey | Ningún valor de ejemplo ("CAMBIAR_...") |
| 4 | Crear la base de datos y aplicar esquema + migraciones 001–005 | Sebastián Aguilar | `\dt` muestra las tablas; FK presentes |
| 5 | Levantar la API y comprobar `/health/ready` | Felipe Maradey | Responde `{"status":"ready"}` |
| 6 | Compilar y publicar el frontend con la URL correcta de la API | Óscar Avellaneda | El sitio abre y lista juegos |
| 7 | Crear la cuenta de administrador (`UPDATE usuario SET rol='admin' ...`) | Felipe Maradey | Acceso a `/admin`; un usuario normal recibe 403 |
| 8 | Ejecutar la lista de humo (§3) | Todo el equipo | 100 % de los casos en ✅ |
| 9 | Programar copias de seguridad (`docs/despliegue/estrategia-backups.md`) | Sebastián Aguilar | Un respaldo restaurado con éxito en una BD de prueba |
| 10 | Capacitar al administrador y entregar manuales | Óscar Avellaneda | Manual de usuario y técnico entregados |

## 3. Lista de humo (después de cada despliegue)
1. `GET /health` y `GET /health/ready` responden 200.
2. La pantalla de inicio carga y muestra ofertas con imágenes.
3. Buscar un juego y filtrar por categoría.
4. Abrir el detalle de un juego y pulsar "Ver oferta".
5. Registrar un usuario nuevo e iniciar sesión.
6. Editar el perfil.
7. Entrar como administrador y crear/editar/eliminar un registro.
8. Un usuario normal que abre `/admin` es redirigido.
9. Recuperar contraseña (llega el correo).

## 4. Riesgos y plan de retorno

| Riesgo | Mitigación |
|---|---|
| Migración de BD falla | Respaldo previo (`scripts/backup_db.sh`); las migraciones son idempotentes |
| CORS mal configurado (el sitio carga pero no hay datos) | `CORS_ORIGINS` debe ser el origen exacto del frontend (con `http://` o `https://` y sin `/` final) |
| URL de la API mal compilada en el frontend | `VITE_API_URL` se fija al compilar; si cambia, recompilar |
| Secretos expuestos | `.env.prod` en `.gitignore`; rotar si se filtra |
| Error tras el despliegue | Volver a la etiqueta anterior (`git checkout vX.Y`), reconstruir y restaurar el último respaldo |

## 5. Criterios de éxito generales
- Lista de humo completa sin errores.
- Tiempo de respuesta de `/juegos` por debajo de 500 ms con 50 usuarios simultáneos (medido: percentil 99 de 88 ms).
- Respaldo diario funcionando y restauración probada.
- Manuales entregados al responsable de soporte.
