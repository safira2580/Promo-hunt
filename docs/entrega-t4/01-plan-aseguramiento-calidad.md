# Plan de Aseguramiento de Calidad (QA) — Promo-hunt

# 1. Propósito

Establecer las actividades, estándares, herramientas y responsabilidades necesarias para garantizar la calidad del software Promo-hunt durante todo el ciclo de vida del proyecto.

# 2. Alcance

Este plan aplica a todas las fases del proyecto: análisis, diseño, desarrollo, pruebas, entrega e implementación, sobre el backend (FastAPI, carpeta be/), el frontend (React, carpeta fe/) y la base de datos PostgreSQL.

# 3. Roles y Responsabilidades

Líder Juan Felipe Maradey Navarro ([COMPLETAR]): coordina actividades de calidad.  
Tester Óscar Fabián Avellaneda Sandoval ([COMPLETAR]): ejecuta pruebas y documenta defectos.  
Desarrollador Juan Sebastián Aguilar García ([COMPLETAR]): aplica buenas prácticas y corrige errores.  
Product Owner Ángel Sebastián Sánchez Calderón ([COMPLETAR]): valida resultados y aprueba versiones.

# 4. Criterios de Calidad

Basado en el modelo ISO/IEC 25010. En Promo-hunt cada atributo se verifica así: funcionalidad (pruebas pytest de la API), fiabilidad (manejo de errores e integridad referencial en la base de datos), seguridad (roles y permisos 401/403, auditoría de dependencias), mantenibilidad (ruff y cobertura mínima), eficiencia (pruebas de carga con Locust) y usabilidad (encuesta a usuarios).

# 5. Herramientas de Aseguramiento de Calidad

GitHub (repositorio) y GitHub Actions (integración continua en cada push); pytest y pytest-cov (pruebas y cobertura mínima de 85%); ruff (análisis estático y formato); pip-audit (dependencias del backend); Docker Compose (base de datos de pruebas en el puerto 5433); carpeta tests/smoke (pruebas de humo) y Locust en perf/locustfile.py (pruebas de carga).

# 6. Actividades del Plan QA

Análisis: revisión de requerimientos y del backlog.  
Diseño: validación del modelo relacional y de las migraciones.  
Desarrollo: ruff y revisión de código antes de integrar ramas a main.  
Pruebas: pytest en cada push (CI) y pruebas de humo en tests/smoke.  
Liberación: validación de la versión candidata y firma del acta de liberación.

# 7. Métricas de Calidad

Cobertura de pruebas (meta ≥ 85%, resultado 86.92%), pruebas aprobadas (75 de 75), hallazgos de análisis estático (0), tasa de defectos, severidad promedio y retrabajo por defectos. Detalle en [03-metricas-de-calidad.md](03-metricas-de-calidad.md).

# 8. Gestión de Defectos

Flujo: Nuevo → En análisis → En corrección → Validado → Cerrado (también Diferido o Rechazado, con justificación).  
Prioridades: Alta, Media, Baja.  
Registro: [05-reporte-de-defectos.md](05-reporte-de-defectos.md) (ID DEF-01, DEF-02…).

# 9. Entregables QA

Plan de pruebas y casos de prueba (carpeta be/app/tests), reporte de defectos ([05-reporte-de-defectos.md](05-reporte-de-defectos.md)), informe de métricas ([03-metricas-de-calidad.md](03-metricas-de-calidad.md)), acta de liberación ([06-acta-de-liberacion.md](06-acta-de-liberacion.md)).

# 10. Control de Cambios

Todo cambio en los requerimientos debe ser evaluado por QA para determinar su impacto en pruebas y planificación. Los cambios de código se integran a main desde ramas de GitHub y deben pasar el CI (pruebas, cobertura mínima de 85% y ruff).

# 11. Cierre del Proyecto

Antes de la liberación final se presenta el informe de cobertura (86.92%, 75 pruebas aprobadas), la evidencia del CI en verde y las conclusiones del proceso QA.


---
Volver al [índice de la entrega](README.md) · Versión PDF/Excel en [originales/](originales/)
