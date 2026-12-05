"""Utilidades para guardar contraseñas con hash (usa werkzeug, ya instalado con Flask).

Compatibilidad: si en la base todavía hay contraseñas en texto plano,
`verificar_y_actualizar` las acepta UNA vez y las convierte a hash.
"""
from werkzeug.security import check_password_hash, generate_password_hash

PREFIJOS_HASH = ("scrypt:", "pbkdf2:")


def hashear(contrasena: str) -> str:
    return generate_password_hash(contrasena)


def esta_hasheada(valor: str) -> bool:
    return bool(valor) and valor.startswith(PREFIJOS_HASH)


def verificar(contrasena: str, guardada: str) -> bool:
    """True si coincide. Soporta hash y, por migración, texto plano."""
    if not guardada:
        return False
    if esta_hasheada(guardada):
        return check_password_hash(guardada, contrasena)
    return contrasena == guardada


def necesita_actualizar(guardada: str) -> bool:
    """True si la contraseña guardada aún está en texto plano."""
    return bool(guardada) and not esta_hasheada(guardada)
