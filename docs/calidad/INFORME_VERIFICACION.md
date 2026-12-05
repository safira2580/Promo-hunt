# Informe final de verificación de calidad

- **Fecha:** [COMPLETAR]
- **Versión / commit probado:** [COMPLETAR]
- **Entorno:** [COMPLETAR: local / Railway]
- **Responsables:** [COMPLETAR]

## 1. Pruebas automáticas

Salida de `tests/smoke/smoke_api.py`: pegar aquí el resumen.

```
[COMPLETAR]
```

Estado del CI: [COMPLETAR enlace a la ejecución en GitHub Actions]

## 2. Casos de prueba manuales

| ID | Caso | Resultado esperado | Resultado obtenido | Estado |
|---|---|---|---|---|
| CP-01 | Ver ofertas en el inicio | Orden de mayor a menor descuento | [COMPLETAR] | [COMPLETAR] |
| CP-02 | Buscar un juego por texto | Solo juegos que coinciden | [COMPLETAR] | [COMPLETAR] |
| CP-03 | Filtrar por categoría | Solo esa categoría | [COMPLETAR] | [COMPLETAR] |
| CP-04 | Ver detalle de un juego | Ofertas por plataforma y mejor precio | [COMPLETAR] | [COMPLETAR] |
| CP-05 | Registrar usuario nuevo | Cuenta creada | [COMPLETAR] | [COMPLETAR] |
| CP-06 | Registrar correo repetido | Rechazo con mensaje | [COMPLETAR] | [COMPLETAR] |
| CP-07 | Login correcto | Sesión abierta | [COMPLETAR] | [COMPLETAR] |
| CP-08 | Login con clave incorrecta | Error con mensaje | [COMPLETAR] | [COMPLETAR] |
| CP-09 | Editar perfil | Datos actualizados | [COMPLETAR] | [COMPLETAR] |
| CP-10 | Cerrar sesión | Sesión cerrada | [COMPLETAR] | [COMPLETAR] |
| CP-11 | Usuario normal en `/admin` y `/api/admin/...` | Bloqueado (403) | [COMPLETAR] | [COMPLETAR] |
| CP-12 | Admin crea, edita y elimina un juego | Cambios reflejados | [COMPLETAR] | [COMPLETAR] |
| CP-13 | Admin gestiona un descuento | Cambio visible en el detalle | [COMPLETAR] | [COMPLETAR] |
| CP-14 | Eliminar un registro con dependencias | Error controlado | [COMPLETAR] | [COMPLETAR] |
| CP-15 | Pedir un juego inexistente | 404 con mensaje | [COMPLETAR] | [COMPLETAR] |

## 3. Defectos

| ID | Defecto | Severidad | Estado | Justificación |
|---|---|---|---|---|
| D-01 | Contraseñas en texto plano en Flask | Alta | [Resuelto / Pendiente] | [COMPLETAR] |
| D-02 | «¿Olvidaste tu contraseña?» sin ruta en el backend | Media | Pendiente | [COMPLETAR] |
| D-03 | «Ver oferta» no redirige a la tienda | Media | Pendiente | [COMPLETAR] |
| D-04 | Login puede fallar con cookies de terceros bloqueadas (dominios distintos) | Media | Pendiente | Solución: dominio propio con subdominios |
| D-05 | Conflicto de merge en el README | Baja | Resuelto con este README | — |
| D-06 | Dos backends en `be/` | Media | Pendiente | [COMPLETAR: cuál es el oficial] |

## 4. Conclusión

Pruebas ejecutadas / aprobadas / falladas: [COMPLETAR]
Estado de la versión (apta / con condicionamientos): [COMPLETAR]
