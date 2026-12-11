# Reporte de defectos — Promo-hunt

## Resumen

| ID | Módulo | Título | Severidad | Prioridad | Estado |
|---|---|---|---|---|---|
| [DEF-01](#def-01) | Backend / CI | Cobertura de pruebas por debajo del umbral del CI | Mayor | Alta | Cerrado |
| [DEF-02](#def-02) | Backend (extras.py, users.py) | Cobertura baja en rutas de extras y usuarios | Menor | Media | Diferido |
| [DEF-03](#def-03) | Frontend (fe) | Vulnerabilidades en la dependencia react-router | [VERIFICAR] | [VERIFICAR] | Cerrado |

## DEF-01

**Cobertura de pruebas por debajo del umbral del CI**

- **Fecha:** 05/12/2026
- **Proyecto:** Promo-hunt
- **Módulo:** Backend / CI
- **Tipo de Defecto:** Calidad / Pruebas
- **Severidad:** Mayor
- **Prioridad:** Alta
- **Estado:** Cerrado
- **Responsable:** Equipo Promo-hunt
- **Versión Detectada:** commit 6b6b780
- **Versión Corregida:** commit 9fd92cb

**Descripción:** El paso 'Pruebas + cobertura mínima 85 %' fallaba: cobertura total 79.83%. Los 60 tests pasaban, pero auth.py estaba en 45%, extras.py en 42% y users.py en 63%.

**Pasos para reproducir:** 1. Hacer push a main  2. Abrir GitHub Actions  3. Ver el paso de pruebas del job backend

**Resultado esperado:** Cobertura ≥ 85% y job en verde

**Resultado obtenido:** Cobertura 79.83%: 'FAIL Required test coverage of 85% not reached'

**Observaciones:** Corregido con be/app/tests/test_auth_recuperacion.py (16 pruebas). Resultado local: 75 pruebas, 86.92% de cobertura.

## DEF-02

**Cobertura baja en rutas de extras y usuarios**

- **Fecha:** 05/12/2026
- **Proyecto:** Promo-hunt
- **Módulo:** Backend (extras.py, users.py)
- **Tipo de Defecto:** Calidad / Pruebas
- **Severidad:** Menor
- **Prioridad:** Media
- **Estado:** Diferido
- **Responsable:** Equipo Promo-hunt
- **Versión Detectada:** commit 9fd92cb
- **Versión Corregida:** —

**Descripción:** extras.py (favoritos, reseñas, reembolsos) tiene 42% de cobertura y users.py 63%. No bloquea el CI, pero deja poco margen sobre el 85%.

**Pasos para reproducir:** 1. cd be  2. pytest --cov=app --cov-report=term-missing  3. Revisar la columna Missing

**Resultado esperado:** Cobertura ≥ 70% por archivo

**Resultado obtenido:** extras.py 42%, users.py 63%

**Evidencia:** Salida de pytest-cov del 05/12/2026

**Observaciones:** Se difiere porque la cobertura total ya cumple (86.92%). Plan: agregar pruebas de favoritos, reseñas y perfil si el equipo tiene tiempo antes de la entrega.

## DEF-03

**Vulnerabilidades en la dependencia react-router**

- **Fecha:** 05/12/2026
- **Proyecto:** Promo-hunt
- **Módulo:** Frontend (fe)
- **Tipo de Defecto:** Seguridad
- **Severidad:** [VERIFICAR]
- **Prioridad:** [VERIFICAR]
- **Estado:** Cerrado
- **Responsable:** Equipo Promo-hunt
- **Versión Detectada:** [COMPLETAR]
- **Versión Corregida:** commit 'fix(fe): actualizar react-router…'

**Descripción:** Se actualizó react-router para corregir vulnerabilidades reportadas en las dependencias del frontend.

**Pasos para reproducir:** 1. cd fe  2. npm audit

**Resultado esperado:** Sin vulnerabilidades conocidas en react-router

**Resultado obtenido:** [COMPLETAR]

**Evidencia:** Historial de commits del repositorio

**Observaciones:** Completar severidad y versiones con el mensaje completo del commit (git log --oneline -n 5 -- fe).


---
Volver al [índice de la entrega](README.md) · Versión PDF/Excel en [originales/](originales/)

---

Tablas de este documento en Excel: [05-reporte-de-defectos-tablas.xlsx](05-reporte-de-defectos-tablas.xlsx)
