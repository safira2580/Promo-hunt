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

- **Juan Felipe Maradey Navarro:** Mi reflexión final es que, gracias al trabajo en equipo, aprendí a convivir con mis compañeros y a trabajar en conjunto para lograr las metas que debíamos alcanzar. Aprendí a mejorar personalmente y a ayudar a mis compañeros a que también mejoraran. Aprendí habilidades de liderazgo, a ser comprometido con mis objetivos y a coordinar a compañeros en un grupo de trabajo.
- **Óscar Fabián Avellaneda Sandoval:** Aprendí a no trabajar solo, ya que sería demasiado trabajo para una sola persona y, si no conoce el tema, puede que al intentar hacerlo solo genere demasiados errores. También aprendí que, cuando estoy programando o revisando y veo un error, en vez de continuar y decir que lo resuelvo después, es mejor tomar un momento, pensar y arreglar ese error antes de que arruine todo el proyecto.
- **Ángel Sebastián Sánchez Calderón:** Mi reflexión final es que aprendí a trabajar en equipo, ya que todos hicimos y aportamos al proyecto, así haya sido una parte muy pequeña. De cierta manera, todo este proceso de formación de este año me hizo madurar y hacerme más responsable, ya sea con la entrega de trabajos o con las llegadas tarde, que era lo que más me pasaba en el colegio. También el SENA me ayudó a prepararme para mi vida laboral, ya que aprendí muchas cosas más profesionales que en el colegio, donde se explicaban cosas básicas. Por el tiempo no pudimos terminar algunos temas que quedaron pendientes.
- **Juan Sebastián Aguilar García:** Entendí lo que es el trabajo en equipo: saber que, sin importar lo que tengas que hacer, muchas veces debes depender de otros en ciertas cosas, y eso hace que todos dejan stduarse para mejorar en el trabajo y como personas. También todo lo que se tuvo que aprender para poder sacar este proyecto adelante, desde lenguajes y documentos hasta errores que uno debe aprender a corregir por sí mismo para mejorar en el área que tanto quiere.

---

Tablas de este documento en Excel: [BACKLOG_Y_RETROSPECTIVA-tablas.xlsx](BACKLOG_Y_RETROSPECTIVA-tablas.xlsx)
