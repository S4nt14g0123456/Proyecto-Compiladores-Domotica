# Pruebas del razonador Domus en Windows, sin abrir MPS y sin librerias de MPS.
# Uso (PowerShell):  .\probar.ps1 -Repo "C:\ruta\Proyecto-Compiladores-Domotica"
# Requiere un JDK 17 o superior en el PATH (javac y java).
# Se excluyen Adaptador.java, Domus.java y TablaEscenario.java, que dependen de la API de MPS.
param(
  [Parameter(Mandatory = $true)][string]$Repo
)
$ErrorActionPreference = 'Stop'
$Repo = (Resolve-Path $Repo).Path
$runtime = Join-Path $Repo 'runtime'
$build = Join-Path $env:TEMP 'domus-build'
if (Test-Path $build) { Remove-Item -Recurse -Force $build }
New-Item -ItemType Directory -Force (Join-Path $build 'out') | Out-Null

$fuentes = Get-ChildItem (Join-Path $runtime 'src\domus\razonador\*.java') |
  Where-Object { $_.Name -notin @('Adaptador.java', 'Domus.java', 'TablaEscenario.java') } |
  ForEach-Object { $_.FullName }
$fuentes += (Join-Path $runtime 'test\PruebasRazonador.java')
$escala = Join-Path $runtime 'test\Escalabilidad.java'
if (Test-Path $escala) { $fuentes += $escala }

# Se compila desde la carpeta de salida: javac busca fuentes implicitas en el directorio actual.
Push-Location $build
& javac -encoding UTF-8 -nowarn -cp $build -d $build @fuentes
$compilo = $LASTEXITCODE
Pop-Location
if ($compilo -ne 0) { Write-Host 'FALLO la compilacion'; exit 1 }

[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
Write-Host '=== Pruebas unitarias del razonador ==='
& java "-Dfile.encoding=UTF-8" "-Dstdout.encoding=UTF-8" -cp $build PruebasRazonador (Join-Path $build 'out')
$codigo = $LASTEXITCODE
if (Test-Path $escala) {
  Write-Host ''
  Write-Host '=== Experimento de escalabilidad ==='
  & java "-Dfile.encoding=UTF-8" "-Dstdout.encoding=UTF-8" -cp $build Escalabilidad
}
exit $codigo
