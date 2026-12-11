# API Endpoints — PromoHunt (FastAPI)

Base local: `http://localhost:8000` · Swagger: `/docs` · Prefijo: `/api/v1`
Autenticación: `Authorization: Bearer <token>` (JWT que devuelve el login).

## Auth (`/api/v1/auth`)

| Método | Ruta | Auth | Descripción |
|---|---|---|---|
| POST | `/register` | No | Registro `{nombre, correo, contrasena}` → 201 |
| POST | `/login` | No | `{correo, contrasena}` → tokens + usuario |
| GET | `/me` | Bearer | Usuario actual |
| POST | `/recuperar-password` | No | Envía el correo de recuperación |
| GET | `/validar-token-reset` | No | Valida el token del enlace (`?token=`) |
| POST | `/restablecer-password` | No | Establece la nueva contraseña con el token |

## Catálogo (`/api/v1`)

| Método | Ruta | Auth | Descripción |
|---|---|---|---|
| GET | `/juegos` | No | Ofertas activas (`?categoria=`) |
| GET | `/juegos/{id_juego}` | No | Detalle del juego y sus descuentos |
| GET | `/categorias` | No | Categorías |
| GET | `/juegos-lista` | No | Lista simple de juegos (para formularios) |

## Reseñas, favoritos y reembolsos (`/api/v1`)

| Método | Ruta | Auth | Descripción |
|---|---|---|---|
| GET | `/resenas` | **[VERIFICAR]** | Listado de reseñas |
| POST | `/resenas` | Bearer **[VERIFICAR]** | Crear reseña (201) |
| GET | `/resenas/mejores` | **[VERIFICAR]** | Reseñas mejor calificadas |
| GET | `/juegos/{id_juego}/resenas` | No | Reseñas de un juego |
| GET | `/favoritos` | Bearer **[VERIFICAR]** | Favoritos del usuario |
| POST | `/favoritos/{id_juego}` | Bearer **[VERIFICAR]** | Agregar favorito (201) |
| DELETE | `/favoritos/{id_juego}` | Bearer **[VERIFICAR]** | Quitar favorito |
| GET | `/reembolsos` | Bearer **[VERIFICAR]** | Reembolsos del usuario |
| POST | `/reembolsos` | Bearer **[VERIFICAR]** | Solicitar reembolso (201) |

## Usuario (`/api/v1/usuario`)

| Método | Ruta | Auth | Descripción |
|---|---|---|---|
| GET | `/perfil` | Bearer | Datos del perfil |
| PUT | `/editar` | Bearer | Editar perfil |

## Administración (rol `admin`)

`be/app/routers/admin.py` genera el CRUD de cada recurso con el mismo patrón:

| Método | Ruta | Descripción |
|---|---|---|
| GET | `<base>/<recurso>` | Listar |
| POST | `<base>/<recurso>` | Crear (201) |
| PUT | `<base>/<recurso>/{item_id}` | Editar |
| DELETE | `<base>/<recurso>/{item_id}` | Eliminar |

`<base>` es `/api/v1/admin` y `<recurso>` es uno de: `juegos`, `descuentos`, `desarrolladores`, `generos`, `categoria` y `resenas` (definidos en `RESOURCES` de `be/app/routers/admin.py`). Todas exigen un token de un usuario con rol admin: sin token responden 401 y con un usuario normal 403. El listado acepta `limit` (1 a 5000, 1000 por defecto) y `offset`.

## Códigos de respuesta

| Código | Significado |
|---|---|
| 200/201 | Éxito / creado |
| 400/422 | Datos inválidos |
| 401 | Sin token o token inválido |
| 403 | Sin permisos (no es admin) |
| 404 | No encontrado |

---

Tablas de este documento en Excel: [api-endpoints-tablas.xlsx](api-endpoints-tablas.xlsx)
