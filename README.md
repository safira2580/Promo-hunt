# 🎮 PromoHunt

> Proyecto formativo SENA · ADSO · 2026
> Plataforma web de descuentos y ofertas en videojuegos.

## Stack

| Capa | Tecnologías |
|---|---|
| Backend activo | Python 3, Flask, Flask-CORS, psycopg2, gunicorn |
| Backend en migración | FastAPI, SQLAlchemy 2, Alembic (carpeta `be/app/`, solo autenticación y juegos) |
| Frontend | React 19, TypeScript, Vite |
| Base de datos | PostgreSQL 17 (Docker Compose en desarrollo) |
| Despliegue | Railway (backend, frontend y Postgres) |

> El frontend usa el backend **Flask** (`be/app.py`, puerto 5000). El de FastAPI está en migración.

## Prerrequisitos

- Python 3.10+
- Node.js 18+
- Docker + Docker Compose
- Git (en Windows, usar Git Bash)

## Instalación para desarrollo

```bash
git clone https://github.com/safira2580/Promo-hunt.git
cd Promo-hunt

# 1. Base de datos
docker compose up -d        # PostgreSQL :5432 | BD de pruebas :5433 | Mailpit :8025

# 2. Backend (Flask)
cd be
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
cp .env.example .env
python app.py               # http://localhost:5000

# 3. Frontend (otra terminal)
cd fe
npm install
npm run dev                 # http://localhost:5173
```

## Estructura

```
Promo-hunt/
├── docker-compose.yml
├── README.md
├── BITACORA.md / CHANGELOG.md
├── scripts/                # backup y restauración de la BD
├── tests/smoke/            # pruebas de humo de la API
├── .github/workflows/      # CI y backup programado
├── docs/
│   ├── requisitos/  diagramas/  presentaciones/  actas/  glosario/
│   ├── gestion/            # backlog y retrospectiva
│   ├── implantacion/       # plan de implantación, backups y migración
│   ├── calidad/            # plan de calidad e informe de verificación
│   └── manual/             # manual de usuario
├── be/                     # Backend (Flask activo + FastAPI en migración)
└── fe/                     # Frontend React
```

## Documentación

- [Backlog y retrospectiva](docs/gestion/BACKLOG_Y_RETROSPECTIVA.md)
- [Plan de implantación](docs/implantacion/PLAN_IMPLANTACION.md)
- [Backups y migración](docs/implantacion/BACKUPS_Y_MIGRACION.md)
- [Plan de calidad](docs/calidad/PLAN_CALIDAD.md)
- [Informe de verificación](docs/calidad/INFORME_VERIFICACION.md)
- [Manual de usuario](docs/manual/MANUAL_USUARIO.md)
