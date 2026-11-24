# Compila el proyecto Domus con MPS 2026.2 sin abrir la interfaz (generacion + TextGen + compilacion Java)
# y compara los artefactos generados (.py / .md) con una copia de referencia, si se indica.
#
# Uso (PowerShell):
#   .\verificacion\mps-make.ps1                      (desde la raiz del repo)
#   .\verificacion\mps-make.ps1 -MpsHome "C:\...\MPS 2026.2" -Java "C:\...\jbr"
#
# Requisitos: MPS 2026.2 y un JBR/JDK 25. Con el instalador .exe de MPS, el JBR esta en <MpsHome>\jbr.
# Con el zip multiplataforma no viene JBR: sirve el de IntelliJ IDEA 2026.x (<IntelliJ>\jbr).
param(
  [string]$Repo = (Join-Path $PSScriptRoot '..'),
  [string]$MpsHome = (Join-Path $env:LOCALAPPDATA 'Programs\MPS-2026.2\MPS 2026.2'),
  [string]$Java = '',
  [switch]$Tests
)
$ErrorActionPreference = 'Stop'
$Repo = (Resolve-Path $Repo).Path
if (-not (Test-Path (Join-Path $MpsHome 'build.txt'))) { throw "No se encontro MPS en '$MpsHome'. Usa -MpsHome." }
if ($Java -eq '') {
  $candidatos = @((Join-Path $MpsHome 'jbr')) + (Get-ChildItem 'C:\Program Files\JetBrains' -Directory -ErrorAction SilentlyContinue | ForEach-Object { Join-Path $_.FullName 'jbr' })
  $Java = $candidatos | Where-Object { Test-Path (Join-Path $_ 'bin\java.exe') } | Select-Object -First 1
  if (-not $Java) { throw 'No se encontro un JBR 25. Usa -Java con la carpeta del JBR.' }
}
$javaExe = Join-Path $Java 'bin\java.exe'
# Los programas nativos escriben en stderr; en PowerShell 5.1 eso no debe abortar el script.
$ErrorActionPreference = 'Continue'
Write-Host "MPS:  $(Get-Content (Join-Path $MpsHome 'build.txt'))"
Write-Host "Java: $Java"

$env:MPS_HOME = $MpsHome
$env:JAVA_HOME = $Java
$antCp = (Join-Path $MpsHome 'lib\ant\lib\ant.jar') + ';' + (Join-Path $MpsHome 'lib\ant\lib\ant-launcher.jar')
$buildXml = Join-Path $PSScriptRoot 'build-mps.xml'
$objetivo = if ($Tests) { 'todo' } else { 'make' }
$log = Join-Path $PSScriptRoot "$objetivo.log"

& $javaExe -cp $antCp org.apache.tools.ant.Main -f $buildXml "-Drepo=$Repo" $objetivo *> $log
$codigo = $LASTEXITCODE
Get-Content $log | Where-Object { $_ -match 'BUILD|target execution time|ERROR|GRAVE' -and $_ -notmatch 'ModulesWatcher' }
if ($codigo -ne 0) { Write-Host "FALLO (codigo $codigo). Log completo: $log"; exit $codigo }

$gen = Join-Path $Repo 'languages\domus.sandbox\source_gen\domus\sandbox'
Write-Host ''
Write-Host 'Artefactos generados por el TextGen:'
Get-ChildItem $gen -Recurse -File | ForEach-Object { Write-Host "  $($_.FullName.Substring($gen.Length + 1))" }
exit 0
