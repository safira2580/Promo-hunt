# Lista de Chequeo T4 — Autoevaluación del equipo

Cierre de Etapa Lectiva: Construcción, Implantación y Calidad · ADSO 228118 · SENA CGMLTI

> Esta es una **autoevaluación preliminar** del equipo con evidencia del repositorio. La calificación oficial la asignan los jurados.

| Campo | Valor |
|---|---|
| Ficha | [COMPLETAR] |
| Equipo | [COMPLETAR] |
| Stack completo | React (`fe/`) + FastAPI (`be/`) + PostgreSQL |
| Repo URL | https://github.com/safira2580/Promo-hunt |
| URL desplegada | [COMPLETAR] |
| Fecha | [COMPLETAR] |

Escala: ✅ cumple · 🟡 parcial · 🔴 pendiente · ➖ no aplica. Ponderación: D1 10 % · D2 35 % · D3 20 % · D4 20 % · D5 15 %.

| # | Dim | Criterio | Estado | Evidencia y lo que falta |
|---|---|---|---|---|
| 1 | D1 | Backlog final con % completado, justificación de lo no alcanzado y retrospectiva de los 4 trimestres | 🔴 | Falta: el equipo debe aportar el backlog final, los porcentajes y la retrospectiva. |
| 2 | D1 | Plan de implantación documentado | 🟡 | Hay documentación de implantación en `docs/` [VERIFICAR]. Falta confirmar secuencia, responsables y criterios de éxito. |
| 3 | D2 | Sistema integrado (frontend + backend + BD) sin errores críticos | 🟡 | Backend: 75 de 75 pruebas y CI en verde ([captura](evidencia/ci-verde-commit-9fd92cb.png)). Falta confirmar la integración completa en el entorno desplegado. |
| 4 | D2 | Manejo de errores robusto e integridad referencial completa | ✅ | `app/errors.py` con 100 % de cobertura; pruebas de errores (409, 422, 503, 500); migración `001_integridad_referencial.sql` con pruebas de llaves foráneas, cascada, `SET NULL` y `CHECK`. |
| 5 | D2 | Roles y permisos funcionales; código limpio y organizado | 🟡 | Backend: roles admin/usuario probados (401/403) y `ruff` sin hallazgos. Falta confirmar los permisos en el frontend. |
| 6 | D2* | IoT / Móvil (si aplica) | ➖ | El proyecto es una aplicación web. |
| 7 | D3 | Desplegado en entorno distinto al local; configuración por ambiente | 🟡 | Existen `docker-compose.prod.yml` y `.env.prod.example`. Falta la URL desplegada accesible; el código usa por defecto `https://promo-hunt-production.up.railway.app` [VERIFICAR si es la oficial]. |
| 8 | D3 | Manual de instalación técnica y manual de usuario con capturas reales | 🟡 | Manuales en `docs/` [VERIFICAR]. Falta confirmar que las capturas son del sistema actual (`scripts/anexar_capturas.sh`). |
| 9 | D3 | Estrategia de copias de seguridad y migración de datos | 🟡 | El historial menciona respaldos en la documentación [VERIFICAR]. Confirmar que el documento existe y está completo. |
| 10 | D4 | Plan de aseguramiento de calidad (estándares, métricas, análisis estático) | ✅ | [Plan QA](01-plan-aseguramiento-calidad.docx), [métricas](03-metricas-de-calidad.xlsx), `ruff` y cobertura mínima de 85 % configurados en el CI. |
| 11 | D4 | Informe final de verificación de calidad | 🟡 | Listos: [reporte de defectos](05-reporte-de-defectos.xlsx) y [métricas](03-metricas-de-calidad.xlsx). Falta consolidar el informe final y llenar los `[COMPLETAR]`. |
| 12 | D5 | Cada integrante explica el sistema completo; reflexión final de los 4 trimestres | 🔴 | Falta: la reflexión y la preparación de cada integrante. |

## Resumen por dimensión

| Dim | Peso | Estado actual |
|---|---|---|
| D1 Gestión | 10 % | Pendiente: ítems 1 y 2 |
| D2 Artefactos técnicos | 35 % | Sólido en backend; confirmar integración y permisos en el frontend |
| D3 Implantación y despliegue | 20 % | Confirmar URL desplegada, manuales con capturas y respaldos |
| D4 Documentación y calidad | 20 % | Plan listo; falta el informe final consolidado |
| D5 Equipo y proceso | 15 % | Pendiente: ítem 12 |

Volver al [índice de la entrega](README.md).
