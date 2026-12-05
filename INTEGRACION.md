# Cambios de código que debe pegar usted (no se pueden hacer sin ver `be/app.py`)

## 1. Contraseñas con hash en Flask (cierra el defecto D-01)

Archivo nuevo: `be/security_passwords.py` (ya incluido).

En `be/app.py`:

```python
from security_passwords import hashear, verificar, necesita_actualizar
```

**Registro** (`/api/registrate`): antes de insertar, use el hash.

```python
contrasena_guardar = hashear(contrasena)   # en vez de guardar `contrasena`
# ... INSERT INTO usuario (..., contrasena, ...) VALUES (..., %s, ...)  con contrasena_guardar
```

**Login** (`/api/login`): en vez de comparar con `==` en SQL o en Python:

```python
# 1. Buscar el usuario solo por correo (SELECT id_usuario, contrasena, ... WHERE correo = %s)
# 2. Verificar:
if not usuario or not verificar(contrasena, usuario["contrasena"]):
    return jsonify({"mensaje": "Credenciales inválidas"}), 401
# 3. Actualizar usuarios antiguos en texto plano:
if necesita_actualizar(usuario["contrasena"]):
    # UPDATE usuario SET contrasena = %s WHERE id_usuario = %s   con hashear(contrasena)
    pass
session["id_usuario"] = usuario["id_usuario"]
```

**Editar perfil** (`/api/usuario/editar`): si cambia la contraseña, guarde `hashear(nueva)`.

**Base de datos:** la columna `usuario.contrasena` debe permitir al menos 255 caracteres:

```sql
ALTER TABLE usuario ALTER COLUMN contrasena TYPE VARCHAR(255);
```

Pruebe con `python tests/smoke/smoke_api.py` y actualice D-01 en `docs/calidad/INFORME_VERIFICACION.md`. Nota: es un hash seguro de werkzeug (scrypt), no bcrypt literal; el backend FastAPI sí usa bcrypt.

## 2. Botón «Ver oferta» (frontend)

En `fe/src/pages/JuegoDetalle`, el botón debería abrir la tienda. Si la tabla `plataforma` tiene `url_tienda` y el detalle de la API la incluye:

```tsx
<button onClick={() => window.open(oferta.url_tienda, "_blank", "noopener,noreferrer")}>
  Ver oferta
</button>
```

Si `url_tienda` no viene en `GET /api/juegos/<id>`, agréguelo al SELECT (JOIN con `plataforma`).

## 3. Recuperación de contraseña

Requiere enviar correos (Mailpit en desarrollo, un servicio SMTP en producción). Si no alcanza el tiempo, es válido dejarla como **no alcanzada** en el backlog y **ocultar el enlace** «¿Olvidaste tu contraseña?» en `fe/src/pages/Login` para no mostrar una función que no existe.

## 4. Backend oficial
Documenten en el README que Flask es el oficial (ya está así en el README incluido) y que `be/app/` es experimental.
