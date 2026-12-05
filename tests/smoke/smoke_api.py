#!/usr/bin/env python3
"""Pruebas de humo de la API FastAPI de PromoHunt (solo biblioteca estándar).

Uso (con el backend corriendo):
    BASE_URL=http://localhost:8000 python tests/smoke/smoke_api.py

Variables opcionales:
    ADMIN_PATH   ruta de un listado de administración (por defecto /api/v1/admin/juegos)
    ADMIN_CORREO / ADMIN_CLAVE   credenciales de un administrador para probar el CRUD protegido

Genera un usuario nuevo en cada ejecución (smoke_<timestamp>@example.com).
"""
import json
import os
import sys
import time
import urllib.error
import urllib.request

BASE = os.environ.get("BASE_URL", "http://localhost:8000").rstrip("/")
ADMIN_PATH = os.environ.get("ADMIN_PATH", "/api/v1/admin/juegos")
ADMIN_CORREO = os.environ.get("ADMIN_CORREO")
ADMIN_CLAVE = os.environ.get("ADMIN_CLAVE")
resultados = []


def llamar(metodo, ruta, cuerpo=None, token=None):
    datos = json.dumps(cuerpo).encode() if cuerpo is not None else None
    req = urllib.request.Request(BASE + ruta, data=datos, method=metodo)
    req.add_header("Content-Type", "application/json")
    if token:
        req.add_header("Authorization", f"Bearer {token}")
    try:
        with urllib.request.urlopen(req, timeout=20) as r:
            return r.status, _json(r.read().decode())
    except urllib.error.HTTPError as e:
        return e.code, _json(e.read().decode())
    except Exception as e:  # sin conexión, etc.
        return 0, {"error": str(e)}


def _json(texto):
    try:
        return json.loads(texto or "{}")
    except ValueError:
        return {"raw": (texto or "")[:200]}


def buscar_token(obj):
    """Busca el token de acceso en la respuesta del login, sea cual sea su forma."""
    claves = ("access_token", "token", "access", "accessToken")
    if isinstance(obj, dict):
        for k in claves:
            if isinstance(obj.get(k), str):
                return obj[k]
        for v in obj.values():
            t = buscar_token(v)
            if t:
                return t
    return None


def probar(nombre, condicion, detalle=""):
    resultados.append((nombre, bool(condicion), detalle))
    print(("OK   " if condicion else "FALLA"), nombre, detalle)


def main():
    print(f"Probando {BASE}\n")
    correo = f"smoke_{int(time.time())}@example.com"
    clave = "Smoke12345!"

    s, d = llamar("GET", "/api/v1/juegos")
    probar("CP-01 GET /api/v1/juegos responde 200", s == 200, f"status={s}")
    s, _ = llamar("GET", "/api/v1/juegos?categoria=1")
    probar("CP-03 filtro por categoría responde 200", s == 200, f"status={s}")
    s, _ = llamar("GET", "/api/v1/categorias")
    probar("GET /api/v1/categorias responde 200", s == 200, f"status={s}")
    s, _ = llamar("GET", "/api/v1/juegos/99999999")
    probar("CP-15 juego inexistente responde 404", s == 404, f"status={s}")
    s, _ = llamar("GET", "/api/v1/juegos/99999999/resenas")
    probar("Reseñas de un juego responde sin error de servidor", s < 500, f"status={s}")

    s, _ = llamar("GET", "/api/v1/auth/me")
    probar("Sin token: /auth/me bloqueado (401/403)", s in (401, 403), f"status={s}")
    s, _ = llamar("GET", ADMIN_PATH)
    probar("Sin token: ruta de admin bloqueada (401/403)", s in (401, 403), f"status={s}  ({ADMIN_PATH})")

    s, _ = llamar("POST", "/api/v1/auth/login", {"correo": correo, "contrasena": "incorrecta"})
    probar("CP-08 login con datos incorrectos rechazado", s in (400, 401, 404, 422), f"status={s}")

    s, _ = llamar("POST", "/api/v1/auth/register", {"nombre": "Smoke Test", "correo": correo, "contrasena": clave})
    probar("CP-05 registro de usuario nuevo (201)", s in (200, 201), f"status={s}")
    s, _ = llamar("POST", "/api/v1/auth/register", {"nombre": "Smoke Test", "correo": correo, "contrasena": clave})
    probar("CP-06 correo repetido rechazado (400/409)", s in (400, 409), f"status={s}")

    s, d = llamar("POST", "/api/v1/auth/login", {"correo": correo, "contrasena": clave})
    token = buscar_token(d)
    probar("CP-07 login correcto devuelve token", s == 200 and bool(token), f"status={s}")

    if token:
        s, _ = llamar("GET", "/api/v1/auth/me", token=token)
        probar("Con token: /auth/me responde 200", s == 200, f"status={s}")
        s, _ = llamar("GET", "/api/v1/usuario/perfil", token=token)
        probar("Con token: /usuario/perfil responde 200", s == 200, f"status={s}")
        s, _ = llamar("GET", "/api/v1/favoritos", token=token)
        probar("Con token: /favoritos responde 200", s == 200, f"status={s}")
        s, _ = llamar("GET", "/api/v1/reembolsos", token=token)
        probar("Con token: /reembolsos responde 200", s == 200, f"status={s}")
        s, _ = llamar("GET", ADMIN_PATH, token=token)
        probar("CP-11 usuario normal en ruta de admin responde 403", s == 403, f"status={s}  ({ADMIN_PATH})")
    else:
        print("   (se omiten las pruebas con sesión porque no hubo token)")

    s, _ = llamar("POST", "/api/v1/auth/recuperar-password", {"correo": correo})
    probar("Recuperar contraseña responde sin error de servidor", s < 500, f"status={s}")
    s, _ = llamar("GET", "/api/v1/auth/validar-token-reset?token=invalido")
    probar("Token de reseteo inválido rechazado (4xx)", 400 <= s < 500, f"status={s}")

    if ADMIN_CORREO and ADMIN_CLAVE:
        s, d = llamar("POST", "/api/v1/auth/login", {"correo": ADMIN_CORREO, "contrasena": ADMIN_CLAVE})
        t = buscar_token(d)
        s, _ = llamar("GET", ADMIN_PATH, token=t)
        probar("CP-12 administrador accede a la ruta de admin (200)", s == 200, f"status={s}")

    ok = sum(1 for _, v, _ in resultados if v)
    print(f"\nResumen: {ok}/{len(resultados)} pruebas aprobadas")
    print(f"Usuario de prueba creado: {correo} (elimínelo si es producción)")
    sys.exit(0 if ok == len(resultados) else 1)


if __name__ == "__main__":
    main()
