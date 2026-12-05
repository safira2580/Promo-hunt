# PromoHunt — Informe final de verificación de calidad

**Versión evaluada:** rama `main` (código del repositorio entregado) · **Fecha del informe:** 05/12/2026
**Referencia:** `docs/calidad/plan-aseguramiento-calidad.md`

> **Alcance del informe:** se revisó el código, la configuración del CI y las evidencias guardadas en el repositorio (E2E y carga). Las cifras de cobertura y el resultado del último CI **deben copiarse de GitHub Actions** (pestaña *Actions*, último run en `main`) en la sección 2; aquí se marcan con ⟨completar⟩.

## 1. Resumen ejecutivo

| Aspecto | Resultado |
|---|---|
| Pruebas automáticas del backend | 43 pruebas definidas (autenticación, juegos, administración, errores) |
| Pruebas E2E | **20 de 23 aprobadas (87 %)** — 3 fallidas |
| Prueba de carga (50 usuarios) | 1.010 peticiones, **0 fallos**, p99 de 88 ms en `/juegos` |
| Análisis estático | ruff (reglas de seguridad), oxlint, tsc, `pip-audit`, `npm audit` en CI |
| Defectos críticos abiertos | Ninguno confirmado; 3 casos E2E por investigar (§4) |
| Conclusión | Apto para uso con las condiciones de §5 |

## 2. Pruebas automáticas del backend (pytest)

| Archivo | Pruebas | Qué verifica |
|---|---|---|
| `test_auth.py` | 6 | Registro, login correcto/incorrecto, `/me` sin token (401), hash inválido o antiguo no produce 500 |
| `test_games.py` | 9 | Solo descuentos activos, orden por %, filtro por categoría, búsqueda sin distinguir mayúsculas, comodines `%` `_` literales, intento de inyección SQL, detalle 200/404, `/health` |
| `test_admin.py` | 27 | 401 sin token, 403 a usuario normal, CRUD de juegos, validaciones 422, descuento (% y ahorro automáticos, precios y fechas inválidas), FK inexistente → 409, `RESTRICT` / `CASCADE` / `SET NULL`, reseña duplicada, `CHECK` de rol, formato común de errores y JSON malformado (no es 500), perfil y cambio de contraseña |
| `test_errors.py` | 1 | Excepciones convertidas en respuestas controladas (sin 500 con traza) |

- Resultado del último CI: ⟨completar: verde/rojo y fecha⟩
- Cobertura total del backend: ⟨completar: % del reporte `term-missing`⟩ (meta ≥ 85 %, el CI falla si baja)

## 3. Otras evidencias

**E2E** (`docs/manual-usuario/resultado-e2e.json`, 10/11/2026, 23 casos)
- ✅ Aprobados (20): carga de inicio y catálogo, búsqueda, detalle, guardas de ruta (anónimo en `/admin` y `/perfil`, usuario normal en `/admin`), login incorrecto, registro, login normal, perfil, acceso admin, los 6 módulos del panel, menú de 7 entradas, vista móvil sin desbordamiento.
- ❌ Fallidos (3): "Sin errores JS ni 5xx" para visitante, usuario y administrador.

**Carga** (`carga-locust-50usuarios.csv`, 50 usuarios)

| Endpoint | Peticiones | Fallos | Mediana | p95 | p99 | Máx. |
|---|---|---|---|---|---|---|
| `GET /juegos` | 569 | 0 | 8 ms | 41 ms | 88 ms | 241 ms |
| `GET /juegos` (carga inicial) | 50 | 0 | 49 ms | 230 ms | 300 ms | 295 ms |
| `GET /categorias` | 342 | 0 | 6 ms | 36 ms | 63 ms | 231 ms |
| `GET /auth/me` | 49 | 0 | 6 ms | 19 ms | 34 ms | 34 ms |

Cumple la meta (p95 < 500 ms) con holgura.

## 4. Defectos

### Resueltos (con prueba que lo evita)
| Defecto | Prueba |
|---|---|
| Contraseñas en texto plano (versión Flask) | Migración a bcrypt; `test_auth.py` |
| Login con hash antiguo o inválido daba error 500 | `test_login_usuario_con_hash_legado_devuelve_401_no_500` |
| Búsqueda con `%` o `_` devolvía resultados erróneos | `test_busqueda_trata_comodines_como_literales` |
| Fechas con zona horaria mal comparadas en descuentos | `test_descuento_fechas_invertidas_rechazadas_con_zona_horaria` |
| Borrado de padres dejaba datos huérfanos o fallaba | Migración 001 + pruebas `CASCADE`/`RESTRICT`/`SET NULL` |
| Conflicto de merge en `database.py` | Corregido (`CHANGELOG.md`) |

### Pendientes
| # | Defecto / riesgo | Severidad | Justificación / plan |
|---|---|---|---|
| D1 | 3 casos E2E "Sin errores JS ni 5xx" fallan | Media | Causa no documentada. Abrir la consola del navegador en cada rol y revisar peticiones 4xx/5xx (p. ej. imágenes faltantes o endpoints de favoritos/reseñas). Volver a ejecutar E2E. |
| D2 | Sin pruebas automáticas de `extras.py` (favoritos, reembolsos, reseñas) ni de recuperación de contraseña | Media | Agregar `test_extras.py` y `test_recuperar.py`. |
| D3 | Migración 002 (`favorito`, `reembolso`) no se aplica con `docker compose` ni con `aplicar_migraciones.py` | **Alta** (en BD nuevas fallan favoritos y reembolsos) | Usar `scripts/aplicar_todas_migraciones.py` (incluido) o agregar 002–005 al `docker-compose`. Documentado en el manual técnico. |
| D4 | `/recuperar-password` responde "Ese correo no existe" (permite averiguar qué correos están registrados) | Media | Es lo que pide US-03; para producción conviene un mensaje neutro. Decisión del equipo. |
| D5 | Sin límite de intentos de login | Media | Pendiente en `CHANGELOG.md` (`slowapi`). |
| D6 | CORS con `allow_methods=["*"]` y `allow_headers=["*"]` | Baja | Restringir a los métodos y cabeceras usados. |
| D7 | Manuales PDF desactualizados (describen Flask, cookies y contraseñas en texto plano) | **Alta** (documental) | Reemplazados por `docs/manuales/` (este entregable). |
| D8 | Historias US-04…US-07, US-09, US-10, US-12 incompletas | Según backlog | Ver `backlog-final-y-retrospectiva.md`. |

## 5. Conclusión y condiciones
El núcleo del sistema (catálogo, autenticación, roles, administración, integridad de datos) está verificado y es robusto. Para entregar como "terminado" se recomienda, en este orden: resolver **D3** (aplicar migraciones), investigar **D1** y volver a correr E2E, completar las cifras de CI de §2 y entregar los manuales actualizados (**D7**). El resto queda como mejora planificada.
