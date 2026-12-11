# La gestión de defectos

Es un proceso clave dentro del aseguramiento de la calidad del software (QA) que se encarga de **identificar, registrar, clasificar, analizar, y dar seguimiento a los defectos** encontrados durante el ciclo de vida del desarrollo del software.

**¿Qué es un defecto?**

Un **defecto** es cualquier desviación entre el comportamiento esperado y el comportamiento real de un sistema. También se le puede llamar **bug, error o incidencia**.

**Fases de la Gestión de Defectos**

1.  **Identificación del defecto**

    - Puede ser detectado durante pruebas, revisiones de código, o incluso por el usuario final.

    - Se registra con detalles: descripción, pasos para reproducir, entorno, severidad, etc.

2.  **Registro del defecto**

    - Se documenta en una herramienta de gestión (como Jira, Bugzilla, Redmine, etc.).

    - Se le asigna un ID único y se establecen campos como:

      - Prioridad

      - Severidad

      - Estado

      - Responsable

3.  **Clasificación del defecto**

    - Según **severidad** (impacto técnico): Crítico, Mayor, Menor, Trivial.

    - Según **prioridad** (urgencia para corregir): Alta, Media, Baja.

4.  **Análisis del defecto**

    - El equipo de desarrollo analiza la causa raíz del defecto.

    - Se decide si se corrige inmediatamente, se difiere o se descarta (en caso de ser irrelevante o duplicado).

5.  **Asignación y corrección**

    - El defecto se asigna a un desarrollador para que lo corrija.

    - Se implementa una solución y se actualiza el estado del defecto (por ejemplo, de "Abierto" a "En progreso").

6.  **Verificación de la corrección**

    - El equipo de QA realiza pruebas para verificar que el defecto ha sido corregido y que no ha introducido regresiones.

7.  **Cierre del defecto**

    - Si la corrección es válida, el defecto se marca como "Cerrado".

    - Si persiste, se reabre para una nueva corrección.

**Estados comunes de un defecto**

| **Estado**  | **Descripción**                                  |
|-------------|--------------------------------------------------|
| Nuevo       | Recién reportado, pendiente de análisis.         |
| Asignado    | Se ha asignado a un desarrollador.               |
| En progreso | El desarrollador está trabajando en la solución. |
| Resuelto    | Se ha aplicado una solución.                     |
| Verificado  | QA ha confirmado que está corregido.             |
| Cerrado     | El ciclo del defecto ha terminado.               |
| Reabierto   | El defecto persiste o ha reaparecido.            |
| Rechazado   | No se considera un defecto válido.               |

**Herramientas para la Gestión de Defectos**

- Jira

- Bugzilla

- Redmine

- Mantis

- Azure DevOps

- TestRail (integrado con gestión de pruebas)

**Importancia de una buena Gestión de Defectos**

- Mejora la calidad del producto final.

- Reduce costos al detectar errores tempranamente.

- Facilita la colaboración entre QA, desarrollo y otros equipos.

- Permite métricas e informes útiles para la mejora continua.

**Aplicación en el proyecto Promo-hunt**

- Los defectos se registran en [05-reporte-de-defectos.md](05-reporte-de-defectos.md) con ID DEF-01, DEF-02… (fecha, módulo, severidad, prioridad, estado, versiones y evidencia).

- DEF-01 (Mayor, Cerrado): la cobertura de pruebas estaba en 79.83% y el CI exigía 85%; se corrigió con be/app/tests/test_auth_recuperacion.py y quedó en 86.92%.

- DEF-02 (Menor, Diferido): cobertura baja en extras.py (42%) y users.py (63%); se difiere porque la cobertura total ya cumple.

- DEF-03 (Cerrado): actualización de react-router para corregir vulnerabilidades en el frontend; completar severidad y versiones.


---
Volver al [índice de la entrega](README.md) · Versión PDF/Excel en [originales/](originales/)

---

Tablas de este documento en Excel: [04-gestion-de-defectos-tablas.xlsx](04-gestion-de-defectos-tablas.xlsx)
