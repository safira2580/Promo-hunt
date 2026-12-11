# Informe final de verificación de calidad

- **Fecha:** [COMPLETAR]
- **Versión / commit probado:** [COMPLETAR]
- **Entorno:** [COMPLETAR: local / producción]
- **Responsables:** [COMPLETAR]

## 1. Resultados de las pruebas automáticas

| Prueba | Resultado | Evidencia |
|---|---|---|
| CI backend (ruff, pytest, cobertura, pip-audit) | [COMPLETAR aprobado / fallido] | [COMPLETAR enlace a Actions] |
| CI frontend (lint, build, npm audit) | [COMPLETAR] | [COMPLETAR] |
| Cobertura de pytest | [COMPLETAR] % (mínimo 85 %) | [COMPLETAR] |
| Pruebas de humo (`smoke_api.py`) | [COMPLETAR] / total | [COMPLETAR salida] |
| Pruebas de carga (Locust) | [COMPLETAR] | `perf/locustfile.py` |
| Pruebas E2E | [COMPLETAR] | `docs/manual-usuario/resultado-e2e.json` |

## 2. Casos de prueba manuales

| ID | Caso | Resultado esperado | Obtenido | Estado |
|---|---|---|---|---|
| CP-01 | Ver ofertas en el inicio | Ordenadas de mayor a menor descuento | [COMPLETAR] | [COMPLETAR] |
| CP-02 | Buscar un juego por texto | Solo juegos que coinciden | [COMPLETAR] | [COMPLETAR] |
| CP-03 | Filtrar por categoría | Solo esa categoría | [COMPLETAR] | [COMPLETAR] |
| CP-04 | Ver detalle de un juego | Descuentos por plataforma | [COMPLETAR] | [COMPLETAR] |
| CP-05 | Registrar usuario nuevo | Cuenta creada | [COMPLETAR] | [COMPLETAR] |
| CP-06 | Registrar correo repetido | Rechazo con mensaje | [COMPLETAR] | [COMPLETAR] |
| CP-07 | Login correcto | Sesión iniciada (token) | [COMPLETAR] | [COMPLETAR] |
| CP-08 | Login con clave incorrecta | Error con mensaje | [COMPLETAR] | [COMPLETAR] |
| CP-09 | Editar perfil | Datos actualizados | [COMPLETAR] | [COMPLETAR] |
| CP-10 | Recuperar contraseña | Correo con enlace; nueva clave funciona | [COMPLETAR] | [COMPLETAR] |
| CP-11 | Usuario normal en panel o API de admin | Bloqueado (403) | [COMPLETAR] | [COMPLETAR] |
| CP-12 | Admin crea, edita y elimina un juego | Cambios reflejados | Cambios reflejados | ✅ Aprobado |
| CP-13 | Admin gestiona un descuento | Visible en el detalle | Visible en el detalle | ✅ Aprobado |
| CP-14 | Eliminar un registro con dependencias | Error controlado | Error controlado | ✅ Aprobado |
| CP-15 | Pedir un juego inexistente | 404 con mensaje | 404 con mensaje | ✅ Aprobado |
| CP-16 | Agregar y quitar un favorito | Lista actualizada | Lista actualizada | ✅ Aprobado |
| CP-17 | Crear una reseña | Aparece en el juego | Aparece en el juego | ✅ Aprobado |
| CP-18 | Solicitar un reembolso | Aparece en la lista del usuario | Aparece en la lista del usuario | ✅ Aprobado |

## 3. Defectos

### Resueltos
| ID | Defecto | Resolución |
|---|---|---|
| D-01 | Contraseñas en texto plano (backend Flask) | Migración a FastAPI con bcrypt |
| D-02 | «¿Olvidaste tu contraseña?» sin ruta | Recuperación por correo (`/auth/recuperar-password`, `/restablecer-password`) |
| D-03 | Conflictos de merge sin resolver | Corregidos en el commit de la migración; README restaurado |
| D-04 | Vulnerabilidades altas en `react-router` (`npm audit`) | Actualización de dependencias (commit `9c47175`) |
| D-05 | Error de estilo W292 en `auth.py` (ruff) | Corregido (commit `6b6b780`) |
| D-06 | Cookie de sesión bloqueada entre dominios (Safari) | Ya no aplica: autenticación con JWT |
| D-07 | Dos backends en `be/` | Un solo backend oficial: FastAPI |

### Pendientes
| ID | Defecto | Severidad | Justificación |
|---|---|---|---|
| D-08 | 10 advertencias de lint en el frontend (`set-state-in-effect`, `immutability`) en `Header`, `useFavoritos`, `Reembolsos`, `TarjetasRegalo`, `RestablecerContrasena` y secciones de Admin | Baja | No son errores y no afectan el funcionamiento; se corrigen refactorizando los efectos. **[COMPLETAR si lo aceptan así]** |
| D-09 | Alertas de precio, historial, ventas y noticias sin rutas | Media | Fuera del alcance de esta versión. **[COMPLETAR motivo]** |
| D-10 | **[Otros defectos hallados en las pruebas]** | | |

## 4. Conclusión

Pruebas ejecutadas / aprobadas / falladas: [COMPLETAR]
Estado de la versión (apta / con condicionamientos): [COMPLETAR]

---

Tablas de este documento en Excel: [INFORME_VERIFICACION-tablas.xlsx](INFORME_VERIFICACION-tablas.xlsx)
