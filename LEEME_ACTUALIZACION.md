# Actualización a FastAPI — cómo aplicarla

Desde la raíz del repo clonado (Git Bash):

```bash
git pull
unzip -o ~/Downloads/promohunt-actualizacion-fastapi.zip -d .
chmod +x scripts/*.sh

# Un solo manual de usuario: el mío (docs/manual) se mueve a su carpeta con las capturas
git rm -r --ignore-unmatch docs/manual
./scripts/anexar_capturas.sh        # agrega las imágenes de docs/manual-usuario/img al manual

git status
```

Reemplaza los archivos de la entrega anterior (no toque `docs/calidad/evidencia/`).
Si ya llenó [COMPLETAR] en alguno, haga `git diff` antes de aceptar el cambio.

Luego:
```bash
git add .
git commit -m "docs: actualizar documentación y pruebas de humo al backend FastAPI"
git push
```

Pendientes que solo el equipo puede llenar: `grep -rn "COMPLETAR\|VERIFICAR" docs/ | wc -l`
