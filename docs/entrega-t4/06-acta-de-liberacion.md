# ACTA DE LIBERACIÓN DEL PROYECTO DE SOFTWARE

**Proyecto:** Promo-hunt (PromoHunt) — plataforma web de descuentos de videojuegos

**Versión:** [COMPLETAR] (ej. v1.0.0)

**Fecha de liberación:** [COMPLETAR] (dd/mm/aaaa)

**Responsable del proyecto:** [COMPLETAR]

**Área solicitante / cliente:** [COMPLETAR]

## 1. OBJETIVO

Formalizar la liberación del sistema Promo-hunt (backend FastAPI, frontend React y base de datos PostgreSQL) una vez verificado el cumplimiento de los criterios de aceptación y las pruebas de calidad establecidas.

## 2. RESUMEN DE VALIDACIONES

| Tipo de Prueba                                | Resultado    | Fecha de Ejecución | Responsable   | Observaciones                                                                                                         |
|-----------------------------------------------|--------------|--------------------|---------------|-----------------------------------------------------------------------------------------------------------------------|
| Pruebas funcionales y de integración (pytest) | ✅ Aprobado  | 05/12/2026         | [COMPLETAR] | 75 de 75 pruebas aprobadas; incluye roles y permisos (401/403), manejo de errores e integridad referencial            |
| Cobertura de pruebas                          | ✅ Aprobado  | 05/12/2026         | [COMPLETAR] | 86.92% frente al mínimo de 85% que exige el CI                                                                        |
| Análisis estático (ruff)                      | ✅ Aprobado  | 05/12/2026         | [COMPLETAR] | Sin hallazgos de lint ni de formato en be/app                                                                         |
| Pruebas de rendimiento                        | ⚪ Pendiente | [COMPLETAR]      | [COMPLETAR] | Pruebas de carga con Locust (perf/locustfile.py); falta registrar el resultado                                        |
| Pruebas de seguridad                          | 🟡 Parcial   | [COMPLETAR]      | [COMPLETAR] | Auditoría de dependencias en el CI (pip-audit) y actualización de react-router (DEF-03); falta registrar el resultado |
| Pruebas de usabilidad                         | ⚪ Pendiente | [COMPLETAR]      | [COMPLETAR] | Aplicar la encuesta de satisfacción a usuarios reales                                                                 |

## 3. CRITERIOS DE ACEPTACIÓN

• Cumplimiento del 100% de los requerimientos funcionales aprobados. Estado: [COMPLETAR]

• Corrección de defectos críticos y mayores detectados en pruebas. Estado: DEF-01 cerrado y DEF-02 (menor) diferido; ver Reporte de defectos.

• Documentación técnica y manuales de usuario actualizados. Estado: [VERIFICAR] contra el backend FastAPI.

• Validación del entorno de producción y respaldo de versiones anteriores. Estado: [COMPLETAR]

## 4. COMPONENTES LIBERADOS

| Componente    | Descripción                                                                                       | Versión        | Responsable   | Estado                                                   |
|---------------|---------------------------------------------------------------------------------------------------|----------------|---------------|----------------------------------------------------------|
| Backend API   | Servicios principales (FastAPI, carpeta be/)                                                      | v[COMPLETAR] | [COMPLETAR] | ✅ Verificado en CI (75 pruebas)                         |
| Frontend Web  | Interfaz de usuario (React, carpeta fe/)                                                          | v[COMPLETAR] | [COMPLETAR] | [VERIFICAR] job del frontend en el CI                  |
| Base de Datos | Esquema PostgreSQL (be/descuentos_juegos_postgres.sql) y migración 001_integridad_referencial.sql | v[COMPLETAR] | [COMPLETAR] | ✅ Integridad verificada en pruebas (FK, cascada, CHECK) |

## 5. ANEXOS

• Informe de pruebas finales: salida de pytest y marca verde del CI en el commit 9fd92cb (informe consolidado: [COMPLETAR])

• Registro de defectos corregidos: [05-reporte-de-defectos.md](05-reporte-de-defectos.md)

• Manual técnico y de usuario: docs/referencia-tecnica y docs/manual-usuario del repositorio

• Capturas o reportes de métricas de calidad: [03-metricas-de-calidad.md](03-metricas-de-calidad.md)

## 6. FIRMAS DE APROBACIÓN

| Nombre                                                 | Cargo                   | Firma | Fecha |
|--------------------------------------------------------|-------------------------|-------|-------|
| \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_ | Líder de Proyecto       |       |       |
| \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_ | QA / Control de Calidad |       |       |
| \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_ | Cliente / Solicitante   |       |       |


---
Volver al [índice de la entrega](README.md) · Versión PDF/Excel en [originales/](originales/)

---

Tablas de este documento en Excel: [06-acta-de-liberacion-tablas.xlsx](06-acta-de-liberacion-tablas.xlsx)
