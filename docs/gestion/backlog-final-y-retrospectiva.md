# PromoHunt — Backlog final y retrospectiva (T1–T4)

**Proyecto:** PromoHunt · SENA ADSO 228118 · **Equipo:** Felipe Maradey, Óscar Avellaneda, Ángel Sánchez, Sebastián Aguilar
**Base del análisis:** las 12 historias de usuario (`docs/requisitos/historias de usuario Completa_Promo hunt.xlsx`), los requisitos funcionales y la revisión del código del repositorio.

> Criterio: ✅ Hecha = existe en el código y hay evidencia (ruta, pantalla o prueba). 🟡 Parcial = existe una parte. 🔴 No hecha = no se encontró implementación.

## 1. Backlog final por historia de usuario

| ID | Historia | Estado | Evidencia / justificación |
|---|---|---|---|
| US-01 | Registro de usuario | ✅ Hecha | `POST /api/v1/auth/register`, bcrypt, mensaje de correo duplicado; pruebas en `test_auth.py`. Pendiente: correo de confirmación. |
| US-02 | Inicio de sesión | ✅ Hecha | `POST /api/v1/auth/login` (JWT); prueba de clave incorrecta (401). |
| US-03 | Restablecer contraseña por correo | ✅ Hecha | `/recuperar-password`, `/validar-token-reset`, `/restablecer-password` y pantallas `RecuperarContrasena` / `RestablecerContrasena`. Envío por Resend (requiere `RESEND_API_KEY`). Sin pruebas automáticas. |
| US-04 | Plataforma preferida en el perfil | 🟡 Parcial | El perfil muestra "Mis plataformas", pero el catálogo no se filtra automáticamente por ellas. |
| US-05 | Filtro por % de descuento | 🔴 No hecha | `GET /juegos` solo filtra por categoría y texto. |
| US-06 | Ordenar por precio o por % | 🟡 Parcial | El listado sale ordenado por % de descuento (fijo); no hay selector ni orden por precio. |
| US-07 | Sección de juegos gratuitos | 🔴 No hecha | No hay endpoint ni pantalla (el precio $0 solo se muestra como "Gratis" en la tarjeta). |
| US-08 | Ficha del juego con precios por tienda | ✅ Hecha | `GET /api/v1/juegos/{id}`, `JuegoDetalle`; "Ver oferta" lleva a la página del juego en la tienda. |
| US-09 | Lista de deseos con precio objetivo | 🟡 Parcial | Hay favoritos (`/favoritos`), pero sin precio objetivo ni notificación. |
| US-10 | Gráfica del historial de descuentos | 🔴 No hecha | La tabla `historial_precios` existe, sin ruta ni gráfica. |
| US-11 | Quitar juego de la lista de deseos | ✅ Hecha | `DELETE /api/v1/favoritos/{id_juego}` y hook `useFavoritos`. |
| US-12 | Modo oscuro / claro | 🟡 Parcial | La interfaz es oscura; no hay selector ni preferencia guardada. |

**Avance:** ✅ 5 · 🟡 4 · 🔴 3 → avance ponderado (hecha = 1, parcial = 0,5) = (5 + 4 × 0,5) / 12 = **7 / 12 ≈ 58 %**.

## 2. Trabajo realizado fuera del backlog original

| Entregable | Evidencia |
|---|---|
| Panel de administración (juegos, descuentos, desarrolladores, géneros, categorías, reseñas) | `routers/admin.py`, módulos en `fe/src/pages/Admin` |
| Reembolsos, tarjetas de regalo, reseñas de usuarios, mejores reseñas y calificación por tienda (estrellas / me gusta) | `routers/extras.py`, migraciones 002, 004, 005 |
| Migración del backend de Flask a FastAPI en capas (routers / services / models / schemas) | `be/app/`, `CHANGELOG.md` |
| Seguridad: bcrypt, JWT, roles con 403, FK con `ON DELETE` explícito | `utils/security.py`, `dependencies.py`, migración 001 |
| Calidad automatizada: CI con ruff (reglas de seguridad), pytest con cobertura mínima 85 %, `pip-audit`, `npm audit` | `.github/workflows/ci.yml` |
| Prueba de carga (50 usuarios) y pruebas E2E | `docs/calidad/evidencia/`, `docs/manual-usuario/resultado-e2e.json` |
| Despliegue en contenedores (nginx + API + PostgreSQL) y en 3 equipos en LAN | `docker-compose.prod.yml`, `fe/nginx.conf` |

## 3. Lo no alcanzado y por qué

| Pendiente | Motivo |
|---|---|
| US-05, US-06 completa, US-07, US-10, US-12 | Se priorizó cerrar el núcleo (catálogo, autenticación, administración, seguridad y despliegue) antes que las funciones de valor agregado. Algunas dependen de datos que el proyecto aún no tiene (historial real de precios). |
| Sincronización con tiendas, notificaciones push, alertas de precio | Requieren APIs externas y un proceso en segundo plano; quedaron fuera del alcance de la etapa lectiva. |
| Correo de confirmación, límite de intentos de login, E2E en CI | Quedaron como "pendiente (opcional)" en `CHANGELOG.md`. |
| Pruebas automáticas de favoritos, reembolsos, reseñas y recuperación de contraseña | Primero se probó el núcleo (auth, juegos, admin). |

## 4. Retrospectiva de los 4 trimestres

> **Equipo: ajusten fechas y anécdotas.** Esta tabla parte de lo que muestra el repositorio.

| Trimestre | Qué se hizo (evidencia) | Qué funcionó | Qué mejorar |
|---|---|---|---|
| T1 | Idea, requisitos funcionales, historias de usuario (07/05/2026), SRS | Alcance claro desde temprano | Se listaron funciones (push, cupones, sincronización) más grandes de lo viable |
| T2 | Diagramas (MER, clases, casos de uso), acta quincenal, primera versión Flask + React | Trabajo en equipo con actas | Backend inicial con contraseñas en texto plano y SQL suelto |
| T3 | Rediseño mobile-first, panel de administración, migración a FastAPI/PostgreSQL | Arquitectura en capas y pruebas | La documentación quedó atrás del código |
| T4 | Integridad referencial, CI, prueba de carga, despliegue, extras, documentación de cierre | Calidad automatizada y despliegue reproducible | Planear la documentación junto al código y probar los módulos nuevos |

**Aprendizajes**
1. Documentar a la par del código: los manuales se escribieron para la versión Flask y quedaron desactualizados tras la migración.
2. Las pruebas automáticas atraparon errores reales (hashes antiguos, fechas con zona horaria, comodines en la búsqueda).
3. Terminar bien el núcleo vale más que muchas funciones a medias.
4. Separar la configuración por ambiente (`.env`, `.env.prod`) evita exponer secretos.

## 5. Siguiente iteración
1. US-05/US-06: parámetros `min_descuento` y `orden` en `GET /juegos` (cambio pequeño).
2. US-12: tema claro/oscuro guardado en `localStorage`.
3. US-09/US-10: poblar `historial_precios` con una tarea diaria; exponer gráfica y precio objetivo.
4. Pruebas de `extras.py` y de recuperación de contraseña; limitar intentos de login.
