# Plan de aseguramiento de calidad

## 1. Estándares

| Área | Estándar | Herramienta |
|---|---|---|
| Python (backend) | PEP 8, línea máx. 120 | `ruff` (config en `be/ruff.toml`) |
| TypeScript / React | Reglas ESLint del proyecto Vite y tipos estrictos | `eslint`, `tsc --noEmit` |
| Git | Ramas por funcionalidad, pull request y revisión antes de unir a `main` | GitHub |
| Base de datos | Nombres en minúscula (snake_case), relaciones con llave foránea | Revisión del esquema |
| Seguridad | Consultas parametrizadas (`%s`), sin secretos en el repositorio, contraseñas con hash | Revisión de código |

## 2. Herramientas configuradas

- **CI en GitHub Actions** (`.github/workflows/ci.yml`): en cada push y pull request ejecuta `ruff`, compilación del backend, `tsc` y `npm run build` del frontend.
- **Pruebas de humo de la API** (`tests/smoke/smoke_api.py`): verifican rutas públicas, errores controlados, sesión y permisos de administrador.
- **Pruebas del backend FastAPI** (`be/app/tests`, pytest): autenticación y juegos.

## 3. Métricas monitoreadas

| Métrica | Meta | Cómo se mide | Valor final |
|---|---|---|---|
| Errores de `ruff` | 0 | Job `backend` del CI | [COMPLETAR] |
| Errores de `tsc` / build | 0 | Job `frontend` del CI | [COMPLETAR] |
| Pruebas de humo aprobadas | 100 % | `python tests/smoke/smoke_api.py` | [COMPLETAR] |
| Casos manuales aprobados | ≥ 90 % | Informe de verificación | [COMPLETAR] |
| Defectos críticos abiertos | 0 | Informe de verificación | [COMPLETAR] |

## 4. Cómo ejecutar

```bash
# Backend
cd be && pip install ruff && ruff check app.py database.py wsgi.py

# Frontend
cd fe && npm install && npx tsc --noEmit && npm run build

# Pruebas de humo (con el backend corriendo)
BASE_URL=http://localhost:5000 python tests/smoke/smoke_api.py
```

Guarden capturas de estas ejecuciones y del tablero verde de GitHub Actions como evidencia.
