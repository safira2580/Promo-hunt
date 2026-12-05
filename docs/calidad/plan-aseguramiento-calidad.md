# PromoHunt — Plan de aseguramiento de la calidad del software (QA)

**Versión 1.0 · SENA ADSO 228118** · Aplica al repositorio `safira2580/Promo-hunt` (backend FastAPI, frontend React/TypeScript, PostgreSQL 17).

## 1. Objetivo y alcance
Asegurar que cada cambio de PromoHunt cumpla los estándares de código, seguridad y funcionamiento definidos aquí **antes** de llegar a `main`. Cubre código, base de datos, documentación y despliegue.

## 2. Estándares

| Área | Estándar | Herramienta / dónde se configura |
|---|---|---|
| Python | Estilo y reglas E, W, F, I, B, UP, **S (seguridad/bandit)**; línea máx. 100; Python 3.12 | `ruff` — `be/pyproject.toml` |
| Frontend | Reglas de hooks de React, componentes, TypeScript estricto | `oxlint` (`fe/.oxlintrc.json`), `tsc -b` |
| Arquitectura | Capas: routers → services → models/schemas; sin SQL suelto en rutas nuevas | Revisión de código |
| Base de datos | FK con `ON DELETE` explícito, `CHECK` de dominio, migraciones idempotentes numeradas | `be/migrations/` |
| Seguridad | Contraseñas con bcrypt, JWT con expiración, roles verificados en backend (403), consultas parametrizadas, validación con Pydantic | Pruebas + ruff `S` |
| Git | Rama por cambio, Pull Request con CI verde, mensajes `tipo: descripción` | GitHub |
| Documentación | Manual técnico y de usuario actualizados con cada versión | Lista de verificación §6 |

## 3. Métricas monitoreadas

| Métrica | Meta | Cómo se mide | Estado actual |
|---|---|---|---|
| Cobertura de pruebas del backend | ≥ 85 % (CI falla si baja) | `pytest --cov-fail-under=85` | Validado por CI (ver informe) |
| Pruebas del backend en verde | 100 % | `pytest` | 43 pruebas definidas |
| Hallazgos de ruff | 0 | `ruff check app` | CI |
| Vulnerabilidades de dependencias | 0 altas/críticas | `pip-audit`, `npm audit --audit-level=high` | CI |
| Pruebas E2E | 100 % | `docs/manual-usuario/resultado-e2e.json` | 20 de 23 (ver informe) |
| Tiempo de respuesta | p95 < 500 ms con 50 usuarios | Locust (`docs/calidad/evidencia/`) | p95 de 41 ms en `/juegos` |
| Defectos abiertos críticos | 0 al entregar | Informe de verificación | Ver informe |

## 4. Herramientas de análisis estático configuradas
`ruff` (lint + formato + seguridad), `oxlint`, `tsc`, `pip-audit`, `npm audit`, todas ejecutadas automáticamente en `.github/workflows/ci.yml` en cada `push` a `main`/`develop` y en cada Pull Request.

## 5. Tipos de prueba

| Nivel | Qué cubre | Dónde |
|---|---|---|
| Unitarias / de API | Autenticación, juegos, administración (CRUD, roles, FK, validaciones, inyección SQL, JSON malformado) | `be/app/tests/` |
| Integridad de BD | `ON DELETE CASCADE / SET NULL / RESTRICT`, `CHECK` de rol | `test_admin.py` |
| E2E | Flujos de visitante, usuario y administrador, guardas de ruta, móvil | `docs/manual-usuario/resultado-e2e.json` |
| Carga | 50 usuarios simultáneos | `docs/calidad/evidencia/carga-locust-50usuarios.csv` |
| Humo | Después de cada despliegue | `docs/gestion/plan-de-implantacion.md` §3 |

## 6. Proceso y puertas de calidad
1. **Antes de abrir el PR:** `ruff check app && ruff format app`, `pytest`, `npm run lint && npm run build`.
2. **PR:** debe pasar CI y tener revisión de al menos otro integrante (qué se revisa: lógica, seguridad, pruebas nuevas, documentación).
3. **Merge a `main`:** solo con CI verde.
4. **Antes de entregar una versión:** E2E, prueba de carga y lista de humo; actualizar el informe de verificación.
5. **Checklist de documentación:** manuales con la versión correcta, capturas actuales, `CHANGELOG.md` al día.

## 7. Gestión de defectos
Cada defecto se registra como *Issue* en GitHub con: pasos, resultado esperado/obtenido y severidad.

| Severidad | Ejemplo | Plazo |
|---|---|---|
| Crítica | No se puede iniciar sesión, pérdida de datos, fuga de datos | Inmediato |
| Alta | Una función principal falla | 2 días |
| Media | Función secundaria o dato incorrecto | 5 días |
| Baja | Texto, estilo | Próxima iteración |

## 8. Roles
| Rol | Responsabilidad |
|---|---|
| Desarrollador | Escribir pruebas, pasar lint, abrir PR |
| Revisor | Revisar el PR con la lista de §6 |
| Responsable de calidad (rotativo) | Ejecutar E2E/carga y mantener el informe |

## 9. Riesgos de calidad conocidos
Ver el informe de verificación: módulos nuevos sin pruebas (favoritos, reembolsos, reseñas, recuperación de contraseña), 3 casos E2E fallidos y falta de límite de intentos de login.
