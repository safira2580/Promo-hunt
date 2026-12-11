# Métricas de calidad — Promo-hunt

Meta y resultado por métrica. Las filas con `[COMPLETAR]` son datos que solo el equipo puede aportar.

| Categoría | Métrica | Fórmula / método | Meta | Resultado | Estado | Observaciones |
|---|---|---|---|---|---|---|
| Producto | Cobertura de pruebas | (Líneas ejecutadas / Líneas totales) × 100 | ≥ 85% (umbral del CI) | 86.92% | 🟢 Cumple | pytest-cov: 803 sentencias, 105 sin cubrir. Pendiente de mejora: extras.py (42%) y users.py (63%) |
| Producto | Pruebas automatizadas aprobadas | (Pruebas aprobadas / Total) × 100 | 100% | 100% (75/75) | 🟢 Cumple | pytest, 05/12/2026; el CI de GitHub quedó en verde en el commit 9fd92cb |
| Producto | Análisis estático (ruff) | Nº de hallazgos de ruff check / ruff format --check | 0 | 0 | 🟢 Cumple | ruff check: All checks passed; 29 archivos con formato correcto |
| Producto | Densidad de defectos | Defectos / KLOC | ≤ 1.5 | [COMPLETAR] | ⚪ Pendiente | Contar KLOC (be/app + fe/src) y dividir los defectos del reporte entre ese valor |
| Proceso | Cumplimiento del cronograma | (Tareas completadas / Planificadas) × 100 | ≥ 90% | [COMPLETAR] | ⚪ Pendiente | Tomar los datos del backlog final del equipo |
| Proceso | Tasa de corrección de defectos | Defectos corregidos / Reportados | ≥ 90% | [COMPLETAR] | ⚪ Pendiente | Calcular con la hoja Reporte de Defectos (hoy hay 2 cerrados y 1 diferido) |
| Mantenimiento | MTTR | Tiempo total reparación / Nº fallas | ≤ 4h | [COMPLETAR] | ⚪ Pendiente | Solo medible con el sistema en operación |
| Fiabilidad | MTBF | Horas operación / Nº fallas | ≥ 120h | [COMPLETAR] | ⚪ Pendiente | Solo medible con el sistema en operación |
| Satisfacción | Satisfacción del usuario | Promedio encuesta (1–5) | ≥ 4 | [COMPLETAR] | ⚪ Pendiente | Requiere aplicar una encuesta a usuarios reales |

## Fuentes de los datos

- **Cobertura 86.92% y 75 pruebas:** Salida de: cd be && pytest --cov=app --cov-report=term-missing --cov-fail-under=85 (05/12/2026)
- **Umbral 85%:** Paso 'Pruebas + cobertura mínima 85 %' del workflow de GitHub Actions
- **ruff:** Salida de: cd be && ruff check app && ruff format --check app (05/12/2026)
- **Filas con [COMPLETAR]:** Datos que solo el equipo puede aportar; no se inventaron valores


---
Volver al [índice de la entrega](README.md) · Versión PDF/Excel en [originales/](originales/)

---

Tablas de este documento en Excel: [03-metricas-de-calidad-tablas.xlsx](03-metricas-de-calidad-tablas.xlsx)
