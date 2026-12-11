# Plan de aseguramiento de calidad

## 1. Estándares

| Área | Estándar | Herramienta |
|---|---|---|
| Python (backend) | PEP 8 + reglas de seguridad (S) y formato | `ruff check` y `ruff format` (config en `be/pyproject.toml` / `be/ruff.toml`) |
| TypeScript / React | Reglas del proyecto y tipos estrictos | `oxlint` (`npm run lint`), `tsc -b` |
| Git | Ramas por funcionalidad y pull request antes de unir a `main` | GitHub |
| Base de datos | snake_case, llaves foráneas, migraciones versionadas | Alembic |
| Seguridad | Contraseñas con bcrypt, JWT, consultas por ORM, sin secretos en el repositorio | Revisión de código, `pip-audit`, `npm audit` |

## 2. Herramientas configuradas (`.github/workflows/ci.yml`)

Se ejecutan en cada push a `main`/`develop` y en cada pull request.

**Backend**
1. PostgreSQL 17 de pruebas como servicio del workflow.
2. `ruff check app` y `ruff format --check app`.
3. `pytest --cov=app --cov-fail-under=85` (cobertura mínima 85 %). Pruebas en `be/app/tests`: `test_auth`, `test_games`, `test_admin`, `test_errors`.
4. `pip-audit -r requirements.txt` (auditoría de dependencias).

**Frontend**
1. `npm ci`, `npm run lint`, `npm run build` (incluye `tsc -b`).
2. `npm audit --omit=dev --audit-level=high`.

**Otras evidencias**
- Pruebas de humo contra el sistema desplegado: `tests/smoke/smoke_api.py`.
- Pruebas de carga con Locust: `perf/locustfile.py`.
- Evidencias guardadas del equipo: `docs/calidad/evidencia/carga-locust-50usuarios.csv` (prueba de carga del 11/11/2026: 50 usuarios, 1.550 peticiones, 0 fallas, mediana 8 ms) y `docs/manual-usuario/resultado-e2e.json` (recorrido E2E del 10/11/2026: 20 de 23 verificaciones aprobadas; fallaron las 3 de «sin errores JS ni 5xx» de visitante, usuario y admin).

## 3. Métricas monitoreadas

| Métrica | Meta | Cómo se mide | Valor final |
|---|---|---|---|
| Errores de `ruff` | 0 | CI backend | 0 (tras corregir W292 en `auth.py`) |
| Cobertura de pruebas | ≥ 85 % | `pytest --cov` | 86.92 % (75 de 75 pruebas, 10/12/2026) |
| Vulnerabilidades altas (backend) | 0 | `pip-audit` | 0 («No known vulnerabilities found») |
| Vulnerabilidades altas (frontend) | 0 | `npm audit` | 0 tras actualizar `react-router` (commit `9c47175`) **[VERIFICAR]** |
| Errores de lint (frontend) | 0 | `oxlint` | 0 errores, 10 advertencias |
| Pruebas de humo aprobadas | 100 % | `smoke_api.py` | 100 % (18 de 18, contra el backend en local con la base de datos semilla, 10/12/2026) |
| Defectos críticos abiertos | 0 | Informe de verificación | 0 (DEF-01 y DEF-03 cerrados; DEF-02 es menor y está diferido) |

## 4. Cómo ejecutar en local

```bash
# Backend
cd be && pip install -r requirements-dev.txt
ruff check app && ruff format --check app
docker compose up -d db-test
pytest --cov=app --cov-report=term-missing --cov-fail-under=85
pip-audit -r requirements.txt

# Frontend
cd fe && npm ci && npm run lint && npm run build
npm audit --omit=dev --audit-level=high

# Pruebas de humo (con el backend corriendo)
BASE_URL=http://localhost:8000 python tests/smoke/smoke_api.py
```

Guarden capturas del tablero verde de GitHub Actions y de estas ejecuciones en `docs/calidad/evidencia/`.

---

Tablas de este documento en Excel: [PLAN_CALIDAD-tablas.xlsx](PLAN_CALIDAD-tablas.xlsx)
