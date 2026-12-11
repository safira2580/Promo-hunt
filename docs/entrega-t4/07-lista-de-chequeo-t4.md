# Lista de Chequeo T4 — Autoevaluación del equipo

Cierre de Etapa Lectiva: Construcción, Implantación y Calidad · ADSO 228118 · SENA CGMLTI

> Autoevaluación preliminar del equipo con evidencia del repositorio. La calificación oficial la asignan los jurados.

| Campo | Valor |
|---|---|
| Ficha | [COMPLETAR] |
| Equipo | Juan Felipe Maradey Navarro, Óscar Fabián Avellaneda Sandoval, Juan Sebastián Aguilar García, Ángel Sebastián Sánchez Calderón |
| Stack completo | React (`fe/`) + FastAPI (`be/`) + PostgreSQL |
| Repo URL | https://github.com/safira2580/Promo-hunt |
| URL desplegada | [COMPLETAR] |
| Fecha | [COMPLETAR] |

Escala: ✅ cumple · 🟡 parcial · 🔴 pendiente · ➖ no aplica. Ponderación: D1 10 % · D2 35 % · D3 20 % · D4 20 % · D5 15 %.

| # | Dim | Criterio | Estado | Evidencia y lo que falta |
|---|---|---|---|---|
| 1 | D1 | Backlog final con % completado, justificación de lo no alcanzado y retrospectiva | 🟡 | [Backlog y retrospectiva](../gestion/BACKLOG_Y_RETROSPECTIVA.md): 15 funcionalidades completadas. Falta el porcentaje final, el motivo de lo no alcanzado y la retrospectiva de los 4 trimestres. |
| 2 | D1 | Plan de implantación documentado | 🟡 | [Plan de implantación](../implantacion/PLAN_IMPLANTACION.md). Falta confirmar secuencia, responsables y criterios de éxito. |
| 3 | D2 | Sistema integrado (frontend + backend + BD) sin errores críticos | 🟡 | Backend: 75 de 75 pruebas y CI en verde ([captura](evidencia/ci-verde-commit-9fd92cb.png)). Falta confirmar la integración en el entorno desplegado. |
| 4 | D2 | Manejo de errores robusto e integridad referencial completa | ✅ | `app/errors.py` con 100 % de cobertura; pruebas de errores (409, 422, 503, 500); migración `001_integridad_referencial.sql` con pruebas de llaves foráneas, cascada, `SET NULL` y `CHECK`. |
| 5 | D2 | Roles y permisos funcionales; código limpio y organizado | 🟡 | Backend: roles admin/usuario probados (401/403) y `ruff` sin hallazgos. Falta confirmar los permisos en el frontend. |
| 6 | D2* | IoT / Móvil (si aplica) | ➖ | El proyecto es una aplicación web. |
| 7 | D3 | Desplegado en entorno distinto al local; configuración por ambiente | 🟡 | `docker-compose.prod.yml` y `.env.prod.example` separan la configuración. El repositorio registra despliegues a `production` en Railway (uno exitoso reciente y otros fallidos). Falta la URL oficial y confirmar que responde. |
| 8 | D3 | Manual de instalación técnica y manual de usuario con capturas reales | 🟡 | [Manual técnico actualizado](../referencia-tecnica/ACTUALIZACION_MANUAL_TECNICO.md), [endpoints de la API](../referencia-tecnica/api-endpoints.md) y carpeta [manual-usuario](../manual-usuario/). Falta confirmar que las capturas son del sistema actual. |
| 9 | D3 | Estrategia de copias de seguridad y migración de datos | 🟡 | [Backups y migración](../implantacion/BACKUPS_Y_MIGRACION.md). Falta revisar que esté completo. |
| 10 | D4 | Plan de aseguramiento de calidad (estándares, métricas, análisis estático) | ✅ | [Plan QA de la entrega](01-plan-aseguramiento-calidad.md), [plan de calidad del proyecto](../calidad/PLAN_CALIDAD.md), [métricas](03-metricas-de-calidad.md); `ruff` y cobertura mínima de 85 % en el CI. |
| 11 | D4 | Informe final de verificación de calidad | 🟡 | [Informe de verificación](../calidad/INFORME_VERIFICACION.md) y [reporte de defectos](05-reporte-de-defectos.md). Falta llenar los `[COMPLETAR]`. |
| 12 | D5 | Cada integrante explica el sistema completo; reflexión final | 🔴 | Falta: la reflexión de cada integrante (sección 3 del [backlog](../gestion/BACKLOG_Y_RETROSPECTIVA.md)) y la preparación de la sustentación. |

## Resumen por dimensión

| Dim | Peso | Estado actual |
|---|---|---|
| D1 Gestión | 10 % | Documentos creados; faltan porcentaje final y retrospectiva |
| D2 Artefactos técnicos | 35 % | Sólido en backend; confirmar integración y permisos en el frontend |
| D3 Implantación y despliegue | 20 % | Confirmar URL desplegada, capturas del manual y respaldos |
| D4 Documentación y calidad | 20 % | Plan listo; completar el informe de verificación |
| D5 Equipo y proceso | 15 % | Pendiente: ítem 12 |

---
Volver al [índice de la entrega](README.md).

---

Tablas de este documento en Excel: [07-lista-de-chequeo-t4-tablas.xlsx](07-lista-de-chequeo-t4-tablas.xlsx)
