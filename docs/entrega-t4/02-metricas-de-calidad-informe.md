# Métricas de calidad en proyectos de software

**1. Métricas de Producto**

Evalúan las características **internas y externas** del software.

| **Métrica**                   | **Descripción**                                    | **Fórmula / Método**                              | **Unidad / Escala** | **Objetivo / Interpretación**        |
|-------------------------------|----------------------------------------------------|---------------------------------------------------|---------------------|--------------------------------------|
| **Densidad de defectos**      | Mide la cantidad de errores por tamaño del código  | Defectos detectados / KLOC (mil líneas de código) | Defectos / KLOC     | ≤ 1.5 indica buena calidad           |
| **Complejidad ciclomática**   | Evalúa la complejidad del código fuente            | M = E - N + 2P (McCabe)                           | Valor numérico      | \< 10 = simple; \> 20 = complejo     |
| **Cobertura de pruebas**      | Porcentaje de código cubierto por casos de prueba  | (Líneas ejecutadas / Líneas totales) × 100        | %                   | ≥ 80% es recomendado                 |
| **Reusabilidad**              | Mide el grado en que componentes son reutilizables | Módulos reutilizados / Total módulos              | %                   | A mayor porcentaje, mayor eficiencia |
| **Eficiencia de rendimiento** | Tiempo promedio de respuesta o uso de recursos     | Tiempo promedio medido                            | Segundos / % CPU    | Menor valor = mejor rendimiento      |

**2. Métricas de Proceso**

Miden la **efectividad del desarrollo, control de cambios y pruebas**.

| **Métrica**                        | **Descripción**                                      | **Fórmula / Método**                             | **Unidad / Escala** | **Interpretación**               |
|------------------------------------|------------------------------------------------------|--------------------------------------------------|---------------------|----------------------------------|
| **Cumplimiento del cronograma**    | Evalúa si las tareas se realizan a tiempo            | (Tareas completadas / Tareas planificadas) × 100 | %                   | ≥ 90% indica buena gestión       |
| **Esfuerzo real vs planificado**   | Compara el trabajo ejecutado con lo planeado         | (Horas reales / Horas planificadas) × 100        | %                   | \> 100% = sobrecarga             |
| **Tasa de corrección de defectos** | Velocidad para resolver errores reportados           | Defectos corregidos / Defectos reportados        | %                   | Ideal ≥ 90%                      |
| **Productividad del equipo**       | Mide rendimiento del equipo en sprints o iteraciones | Puntos completados / Sprint                      | Puntos              | Depende del histórico del equipo |

**3. Métricas de Mantenimiento y Fiabilidad**

Se usan después del despliegue o en versiones posteriores.

| **Métrica**                           | **Descripción**                        | **Fórmula / Método**                          | **Unidad / Escala** | **Interpretación**           |
|---------------------------------------|----------------------------------------|-----------------------------------------------|---------------------|------------------------------|
| **MTBF (Mean Time Between Failures)** | Tiempo promedio entre fallas           | Horas de operación / Número de fallas         | Horas               | Mayor = más confiable        |
| **MTTR (Mean Time To Repair)**        | Tiempo promedio para reparar una falla | Tiempo total de reparación / Número de fallas | Horas               | Menor = mejor mantenibilidad |
| **Tasa de defectos en producción**    | Fallas detectadas post-lanzamiento     | Defectos en producción / Total defectos       | %                   | \< 10% es aceptable          |
| **Satisfacción del usuario**          | Opinión de usuarios finales            | Promedio de encuestas (1–5)                   | Escala              | ≥ 4 indica alta satisfacción |

**4. Informe de Métricas de Calidad — Promo-hunt**

| **Indicador**                   | **Resultado** | **Meta**              | **Estado**   | **Observaciones**                             |
|---------------------------------|---------------|-----------------------|--------------|-----------------------------------------------|
| Cobertura de pruebas            | 86.92%        | ≥ 85% (umbral del CI) | 🟢 Cumple    | 75 pruebas; falta cubrir extras.py y users.py |
| Pruebas automatizadas aprobadas | 75 / 75       | 100%                  | 🟢 Cumple    | CI en verde en el commit 9fd92cb              |
| Análisis estático (ruff)        | 0 hallazgos   | 0                     | 🟢 Cumple    | 29 archivos con formato correcto              |
| Densidad de defectos            | [COMPLETAR] | ≤ 1.5 / KLOC          | ⚪ Pendiente | Contar KLOC del código propio                 |
| Cumplimiento del cronograma     | [COMPLETAR] | ≥ 90%                 | ⚪ Pendiente | Tomar del backlog final                       |
| Satisfacción del usuario        | [COMPLETAR] | ≥ 4                   | ⚪ Pendiente | Requiere encuesta a usuarios                  |

**5. Herramientas para medir calidad**

- **SonarQube:** Análisis estático del código (bugs, duplicaciones, cobertura). En Promo-hunt el análisis estático lo hace ruff.

- **JMeter o Gatling:** Métricas de rendimiento y carga.

- **JIRA / Azure DevOps:** Seguimiento de defectos y productividad.

- **TestRail / Katalon / Selenium:** Métricas de pruebas automatizadas.

- **Google Analytics / Hotjar:** Para medir experiencia y usabilidad.


---
Volver al [índice de la entrega](README.md) · Versión PDF/Excel en [originales/](originales/)

---

Tablas de este documento en Excel: [02-metricas-de-calidad-informe-tablas.xlsx](02-metricas-de-calidad-informe-tablas.xlsx)
