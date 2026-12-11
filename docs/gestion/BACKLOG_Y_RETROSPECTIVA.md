# Backlog final y retrospectiva

Estado según el código de `main` (routers de `be/app`, páginas de `fe/src/pages`, CI y commits). Confirme cada fila con su tablero y cambie lo que no coincida.

## 1. Backlog final

| Funcionalidad | Estado | Evidencia |
|---|---|---|
| Catálogo de juegos con mejor oferta, categoría y plataforma | Completado | `GET /api/v1/juegos`, `/categorias` |
| Detalle de juego con descuentos por plataforma | Completado | `GET /api/v1/juegos/{id}` · `JuegoDetalle.tsx` |
| Registro e inicio de sesión (bcrypt + JWT) | Completado | `auth.py` · `Login.tsx`, `Registro.tsx` |
| Recuperación de contraseña por correo | Completado | `/auth/recuperar-password`, `/restablecer-password` · `RecuperarContrasena.tsx`, `RestablecerContrasena.tsx` |
| Perfil de usuario | Completado | `/usuario/perfil`, `/usuario/editar` · `Perfil.tsx` |
| Favoritos | Completado | `/favoritos` · `Favoritos.tsx` |
| Reseñas | Completado | `/resenas`, `/juegos/{id}/resenas` · `Resenas.tsx` |
| Reembolsos | Completado | `/reembolsos` · `Reembolsos.tsx` |
| Tarjetas de regalo | Completado | `TarjetasRegalo.tsx` (genera un correo de solicitud) **[VERIFICAR alcance]** |
| Panel de administración (catálogo, juegos, descuentos, desarrolladores, géneros, categorías, reseñas) | Completado | `admin.py` · `pages/Admin/Secciones` |
| Roles y permisos (usuario / admin) | Completado | `dependencies.py`, `test_admin.py` |
| Migración de Flask a FastAPI | Completado | Commit «API FastAPI completa (admin/perfil/roles)» |
| Integridad referencial y migraciones de BD | Completado | Alembic (`be/alembic`, `be/migrations`) **[VERIFICAR]** |
| Despliegue con Docker | Completado | `be/Dockerfile`, `fe/Dockerfile`, `docker-compose.prod.yml` |
| Integración continua y pruebas automáticas | Completado | `.github/workflows/ci.yml`, `be/app/tests`, `perf/locustfile.py` |
| Alertas de precio, historial de precios, ventas y noticias | No alcanzado | Las tablas existen; no hay rutas ni pantallas. **[COMPLETAR motivo]** |
| Botón de compra / «Ver oferta» a la tienda | Completado | «Ver oferta» abre la tienda del juego (`JuegoDetalle.tsx`); la compra dentro de la app (ramas `feat/boton-comprar` y `feat/comprar-ficha`) se revirtió |

**Porcentaje completado** = (completadas + 0,5 × parciales) ÷ total × 100 = (16 + 0) ÷ 17 × 100 = **94** %
Evidencia del tablero: **[COMPLETAR enlace GitHub Projects/Trello]**

## 2. Retrospectiva de los 4 trimestres

| Trimestre | Qué se entregó | Qué funcionó | Qué no funcionó | Aprendizaje |
|---|---|---|---|---|
| 1 | [COMPLETAR] | [COMPLETAR] | [COMPLETAR] | [COMPLETAR] |
| 2 | [COMPLETAR] | [COMPLETAR] | [COMPLETAR] | [COMPLETAR] |
| 3 | [COMPLETAR] | [COMPLETAR] | [COMPLETAR] | [COMPLETAR] |
| 4 | [COMPLETAR] | [COMPLETAR] | [COMPLETAR] | [COMPLETAR] |

Temas con evidencia en el repositorio: la migración de Flask a FastAPI y la resolución de conflictos de merge; el paso de contraseñas en texto plano a bcrypt y de cookies a JWT; el CI con pruebas, cobertura mínima del 85 % y auditoría de dependencias; el trabajo en ramas por funcionalidad.

## 3. Reflexión final por integrante

- Juan Felipe Maradey Navarro: [COMPLETAR]
- Óscar Fabián Avellaneda Sandoval: [COMPLETAR]
- Ángel Sebastián Sánchez Calderón: [COMPLETAR]
- Juan Sebastián Aguilar García: [COMPLETAR]

---

Tablas de este documento en Excel: [BACKLOG_Y_RETROSPECTIVA-tablas.xlsx](BACKLOG_Y_RETROSPECTIVA-tablas.xlsx)
