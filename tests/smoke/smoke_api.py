#!/usr/bin/env python3
"""Pruebas de humo de la API de PromoHunt (solo biblioteca estándar).

Uso:
    BASE_URL=http://localhost:5000 python tests/smoke/smoke_api.py

Supuestos (ajústelos arriba si su backend usa otros nombres de campo):
  - POST /api/registrate  {nombre, correo, contrasena}
  - POST /api/login       {correo, contrasena}
Las pruebas de rutas protegidas aceptan 401 o 403 cuando no hay permisos.
"""
import json
import os
import sys
import time
import urllib.error
import urllib.request
from http.cookiejar import CookieJar

BASE = os.environ.get("BASE_URL", "http://localhost:5000").rstrip("/")
CAMPO_CLAVE = os.environ.get("CAMPO_CLAVE", "contrasena")

jar = CookieJar()
opener = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(jar))
resultados = []


def llamar(metodo, ruta, cuerpo=None):
    datos = json.dumps(cuerpo).encode() if cuerpo is not None else None
    req = urllib.request.Request(BASE + ruta, data=datos, method=metodo)
    req.add_header("Content-Type", "application/json")
    try:
        with opener.open(req, timeout=20) as r:
            texto = r.read().decode() or "{}"
            return r.status, _json(texto)
    except urllib.error.HTTPError as e:
        return e.code, _json(e.read().decode() or "{}")
    except Exception as e:  # sin conexión, etc.
        return 0, {"error": str(e)}


def _json(texto):
    try:
        return json.loads(texto)
    except ValueError:
        return {"raw": texto[:200]}


def probar(nombre, condicion, detalle=""):
    resultados.append((nombre, bool(condicion), detalle))
    print(("OK   " if condicion else "FALLA"), nombre, detalle)


def main():
    print(f"Probando {BASE}\n")
    sufijo = str(int(time.time()))
    correo = f"smoke_{sufijo}@example.com"
    clave = "Smoke12345!"

    s, d = llamar("GET", "/api/juegos")
    probar("CP-01 GET /api/juegos devuelve 200 y lista", s == 200, f"status={s}")
    s, _ = llamar("GET", "/api/juegos?buscar=a")
    probar("CP-02 búsqueda por texto responde 200", s == 200, f"status={s}")
    s, d = llamar("GET", "/api/categorias")
    probar("GET /api/categorias responde 200", s == 200, f"status={s}")
    s, _ = llamar("GET", "/api/juegos?categoria=" + "1")
    probar("CP-03 filtro por categoría responde 200", s == 200, f"status={s}")
    s, _ = llamar("GET", "/api/juegos/99999999")
    probar("CP-15 juego inexistente responde 404", s == 404, f"status={s}")

    s, _ = llamar("GET", "/api/usuario/me")
    probar("Sin sesión: /api/usuario/me responde 401", s == 401, f"status={s}")
    s, _ = llamar("GET", "/api/admin/juegos")
    probar("Sin sesión: /api/admin/juegos bloqueado (401/403)", s in (401, 403), f"status={s}")

    s, _ = llamar("POST", "/api/login", {"correo": correo, CAMPO_CLAVE: "incorrecta"})
    probar("CP-08 login con datos incorrectos rechazado (400/401/404)", s in (400, 401, 404), f"status={s}")

    s, _ = llamar("POST", "/api/registrate", {"nombre": "Smoke Test", "correo": correo, CAMPO_CLAVE: clave})
    probar("CP-05 registro de usuario nuevo (200/201)", s in (200, 201), f"status={s}")
    s, _ = llamar("POST", "/api/registrate", {"nombre": "Smoke Test", "correo": correo, CAMPO_CLAVE: clave})
    probar("CP-06 correo repetido rechazado (400/409)", s in (400, 409), f"status={s}")

    s, _ = llamar("POST", "/api/login", {"correo": correo, CAMPO_CLAVE: clave})
    probar("CP-07 login correcto (200)", s == 200, f"status={s}")
    s, _ = llamar("GET", "/api/usuario/me")
    probar("Con sesión: /api/usuario/me responde 200", s == 200, f"status={s}")
    s, _ = llamar("GET", "/api/usuario/perfil")
    probar("Con sesión: /api/usuario/perfil responde 200", s == 200, f"status={s}")
    s, d = llamar("GET", "/api/admin/juegos")
    probar("CP-11 usuario normal en /api/admin/juegos responde 403", s == 403, f"status={s}")
    s, _ = llamar("POST", "/api/logout")
    probar("CP-10 logout responde 200", s == 200, f"status={s}")
    s, _ = llamar("GET", "/api/usuario/me")
    probar("Tras logout: /api/usuario/me responde 401", s == 401, f"status={s}")

    ok = sum(1 for _, v, _ in resultados if v)
    total = len(resultados)
    print(f"\nResumen: {ok}/{total} pruebas aprobadas")
    print(f"Usuario de prueba creado: {correo} (elimínelo de la base si es producción)")
    sys.exit(0 if ok == total else 1)


if __name__ == "__main__":
    main()
