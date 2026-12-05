# Cómo agregar estos archivos a su repositorio

```bash
cd Promo-hunt                       # su repo clonado
git pull
unzip -o ../promohunt-pendientes.zip -d .
# El README.md se reemplaza (elimina el conflicto de merge). Revise que no pierda nada importante.
git status
git add .
git commit -m "docs: backlog, implantación, backups, calidad, manual de usuario; ci y pruebas de humo"
git push
```

Después:
1. Lea `INTEGRACION.md` y haga los cambios de código (hash de contraseñas, «Ver oferta»).
2. Busque más conflictos de merge: `grep -rn "<<<<<<<" --include="*.md" --include="*.py" --include="*.ts*" .`
3. En GitHub, cree el secreto `DATABASE_URL` (Settings → Secrets → Actions) para el backup diario.
4. Ejecute `BASE_URL=<su url> python tests/smoke/smoke_api.py` y pegue el resultado en `docs/calidad/INFORME_VERIFICACION.md`.
5. Busque `[COMPLETAR]` en todo el repo y llene cada uno: `grep -rn "COMPLETAR" docs/`
6. Tome las capturas reales y agréguelas al manual de usuario.
7. Si ya tiene `be/ruff.toml`, `tests/` o `.github/workflows/` propios, no los sobrescriba: fusione.
