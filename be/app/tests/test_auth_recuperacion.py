"""
Pruebas del flujo de recuperación de contraseña (app/routers/auth.py).
No se envían correos reales: urlopen se simula con monkeypatch.
"""

import io
import urllib.error
from datetime import UTC, datetime, timedelta

import jwt

from app.models.user import User
from app.routers import auth as auth_router
from app.utils.security import hash_password

CORREO = "reset@promohunt-tests.com"
BASE = "/api/v1/auth"


def _crear_usuario(db, correo: str = CORREO, clave: str = "clave123") -> User:
    user = User(nombre="Reset", correo=correo, contrasena=hash_password(clave), rol="user")
    db.add(user)
    db.commit()
    return user


def _token(correo: str, purpose: str = "password_reset", minutos: int = 15) -> str:
    ahora = datetime.now(UTC)
    payload = {
        "sub": "1",
        "correo": correo,
        "purpose": purpose,
        "iat": ahora,
        "exp": ahora + timedelta(minutes=minutos),
    }
    return jwt.encode(payload, auth_router.SECRET_KEY, algorithm=auth_router.ALGORITHM)


class _RespuestaFalsa:
    status = 200

    def read(self):
        return b'{"id": "fake"}'

    def __enter__(self):
        return self

    def __exit__(self, *args):
        return False


# ---------- validar-token-reset ----------


def test_validar_token_valido(client, db):
    user = _crear_usuario(db)
    token = auth_router._crear_token_reset(user)
    r = client.get(f"{BASE}/validar-token-reset", params={"token": token})
    assert r.status_code == 200
    assert r.json() == {"valido": True, "correo": CORREO}


def test_validar_token_expirado(client, db):
    _crear_usuario(db)
    r = client.get(f"{BASE}/validar-token-reset", params={"token": _token(CORREO, minutos=-1)})
    assert r.status_code == 400
    assert "expirado" in r.json()["detail"].lower() or "expirado" in str(r.json()).lower()


def test_validar_token_malformado(client):
    r = client.get(f"{BASE}/validar-token-reset", params={"token": "basura"})
    assert r.status_code == 400


def test_validar_token_con_proposito_distinto(client, db):
    _crear_usuario(db)
    r = client.get(f"{BASE}/validar-token-reset", params={"token": _token(CORREO, purpose="otro")})
    assert r.status_code == 400


def test_validar_token_de_usuario_inexistente(client):
    r = client.get(
        f"{BASE}/validar-token-reset", params={"token": _token("nadie@promohunt-tests.com")}
    )
    assert r.status_code == 404


# ---------- recuperar-password ----------


def test_recuperar_correo_inexistente(client):
    r = client.post(f"{BASE}/recuperar-password", json={"correo": "nadie@promohunt-tests.com"})
    assert r.status_code == 404


def test_recuperar_sin_resend_api_key(client, db, monkeypatch):
    _crear_usuario(db)
    monkeypatch.delenv("RESEND_API_KEY", raising=False)
    r = client.post(f"{BASE}/recuperar-password", json={"correo": CORREO})
    assert r.status_code == 200
    assert r.json()["ok"] is True


def test_recuperar_con_resend_ok(client, db, monkeypatch):
    _crear_usuario(db)
    monkeypatch.setenv("RESEND_API_KEY", "re_clave_falsa")
    monkeypatch.setattr(auth_router.urllib.request, "urlopen", lambda *a, **k: _RespuestaFalsa())
    r = client.post(f"{BASE}/recuperar-password", json={"correo": CORREO})
    assert r.status_code == 200
    assert CORREO in r.json()["mensaje"]


def test_recuperar_resend_responde_error_http(client, db, monkeypatch):
    _crear_usuario(db)
    monkeypatch.setenv("RESEND_API_KEY", "re_clave_falsa")

    def falla(*args, **kwargs):
        raise urllib.error.HTTPError(
            "https://api.resend.com/emails", 422, "Error", {}, io.BytesIO(b"detalle")
        )

    monkeypatch.setattr(auth_router.urllib.request, "urlopen", falla)
    r = client.post(f"{BASE}/recuperar-password", json={"correo": CORREO})
    assert r.status_code == 502


def test_recuperar_resend_sin_conexion(client, db, monkeypatch):
    _crear_usuario(db)
    monkeypatch.setenv("RESEND_API_KEY", "re_clave_falsa")

    def falla(*args, **kwargs):
        raise urllib.error.URLError("sin red")

    monkeypatch.setattr(auth_router.urllib.request, "urlopen", falla)
    r = client.post(f"{BASE}/recuperar-password", json={"correo": CORREO})
    assert r.status_code == 502


# ---------- restablecer-password ----------


def _restablecer(client, token, nueva, confirmar):
    return client.post(
        f"{BASE}/restablecer-password",
        json={"token": token, "nueva_contrasena": nueva, "confirmar_contrasena": confirmar},
    )


def test_restablecer_contrasenas_no_coinciden(client, db):
    _crear_usuario(db)
    r = _restablecer(client, _token(CORREO), "nueva123", "otra1234")
    assert r.status_code == 400


def test_restablecer_contrasena_corta(client, db):
    _crear_usuario(db)
    r = _restablecer(client, _token(CORREO), "123", "123")
    assert r.status_code == 422


def test_restablecer_token_invalido(client):
    r = _restablecer(client, "basura", "nueva123", "nueva123")
    assert r.status_code == 400


def test_restablecer_usuario_inexistente(client):
    r = _restablecer(client, _token("nadie@promohunt-tests.com"), "nueva123", "nueva123")
    assert r.status_code == 404


def test_restablecer_exitoso_y_login_con_nueva_clave(client, db):
    _crear_usuario(db)
    r = _restablecer(client, _token(CORREO), "nueva123", "nueva123")
    assert r.status_code == 200
    assert r.json()["ok"] is True

    ok = client.post(f"{BASE}/login", json={"correo": CORREO, "contrasena": "nueva123"})
    assert ok.status_code == 200
    viejo = client.post(f"{BASE}/login", json={"correo": CORREO, "contrasena": "clave123"})
    assert viejo.status_code == 401
