# Prueba automática: copia PRE, borra la base, la restaura con la copia PRE y saca la copia POST.
# Solo para la base LOCAL de Docker (contenedor promohunt_db). Nunca contra producción.
# Uso (PowerShell, desde la raíz del proyecto, con Docker abierto y el backend detenido):
#   powershell -ExecutionPolicy Bypass -File scripts\prueba_borrado_restauracion.ps1

$C   = "promohunt_db"
$DB  = "descuentos_juegos"
$SQL = "SELECT (SELECT count(*) FROM juego)||' juegos, '||(SELECT count(*) FROM descuento)||' descuentos, '||(SELECT count(*) FROM resena)||' resenas';"

function Paso($n, $texto) { Write-Host "`n== $n. $texto" -ForegroundColor Cyan }
function Falla($texto) { Write-Host $texto -ForegroundColor Red; exit 1 }
function Contar { docker exec $C psql -U promohunt -d $DB -t -A -c $SQL 2>$null }

$fecha = Get-Date -Format "yyyy-MM-dd_HHmmss"
$pre   = "backups/promohunt_pre-auto_$fecha.dump"
$post  = "backups/promohunt_post-auto_$fecha.dump"
New-Item -ItemType Directory -Force backups | Out-Null

Paso 1 "Conteo antes de borrar"
$antes = Contar
if ($LASTEXITCODE -ne 0 -or -not $antes) { Falla "La base no responde. Corra: docker compose up -d db" }
Write-Host $antes

Paso 2 "Copia PRE"
docker exec $C pg_dump -U promohunt -d $DB -Fc -f /tmp/pre.dump
if ($LASTEXITCODE -ne 0) { Falla "Falló la copia PRE. No se borra nada." }
docker cp "${C}:/tmp/pre.dump" $pre | Out-Null
if (-not (Test-Path $pre)) { Falla "No se guardó $pre. No se borra nada." }
Write-Host "Copia creada: $pre ($([math]::Round((Get-Item $pre).Length / 1KB)) KB)"

Paso 3 "Eliminar la base de datos"
docker exec $C psql -U promohunt -d postgres -q -c "DROP DATABASE $DB WITH (FORCE);"
if ($LASTEXITCODE -ne 0) { Falla "No se pudo eliminar la base." }

Paso 4 "Comprobar que se eliminó"
$borrada = Contar
if ($LASTEXITCODE -eq 0) { Falla "La base todavía existe: $borrada" }
Write-Host "La base '$DB' ya no existe." -ForegroundColor Yellow

Paso 5 "Restaurar con la copia PRE"
docker exec $C psql -U promohunt -d postgres -q -c "CREATE DATABASE $DB OWNER promohunt;"
docker cp $pre "${C}:/tmp/restaurar.dump" | Out-Null
docker exec $C pg_restore -U promohunt -d $DB --no-owner /tmp/restaurar.dump
if ($LASTEXITCODE -ne 0) { Write-Host "pg_restore terminó con avisos; se revisa con el conteo." -ForegroundColor Yellow }

Paso 6 "Conteo después de restaurar"
$despues = Contar
Write-Host $despues
if ($despues -ne $antes) { Falla "Los datos no coinciden. Antes: $antes" }
Write-Host "Restauración correcta: mismos datos que antes de borrar." -ForegroundColor Green

Paso 7 "Copia POST"
docker exec $C pg_dump -U promohunt -d $DB -Fc -f /tmp/post.dump
docker cp "${C}:/tmp/post.dump" $post | Out-Null
if (-not (Test-Path $post)) { Falla "No se guardó la copia POST." }
Write-Host "Copia creada: $post ($([math]::Round((Get-Item $post).Length / 1KB)) KB)"

Write-Host "`nListo. Copias en la carpeta backups:" -ForegroundColor Green
Get-ChildItem backups -Filter "*_$fecha.dump" | Format-Table Name, Length -AutoSize
