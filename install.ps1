# Instala psc2rap (Pseint2Rap, binario Rust) en Windows.
# Uso: irm https://raw.githubusercontent.com/ZLostTK/Pseint2Rap/main/install.ps1 | iex

$ErrorActionPreference = "Stop"

$BinRepo = "ZLostTK/Pseint2Rap"   # publico: binarios
$InstallDir = Join-Path $env:LOCALAPPDATA "Pseint2Rap"
$BinDir = Join-Path $InstallDir "bin"

function Write-Step($msg) { Write-Host "[psc2rap] $msg" -ForegroundColor Cyan }
function Write-Warn2($msg) { Write-Host "[psc2rap] $msg" -ForegroundColor Yellow }

function Add-ToUserPath($dir) {
  $userPath = [Environment]::GetEnvironmentVariable("Path", "User")
  if (-not $userPath) { $userPath = "" }
  $parts = $userPath.Split(';') | Where-Object { $_ -ne "" }
  $already = $parts | Where-Object { $_.TrimEnd('\') -ieq $dir.TrimEnd('\') }
  if ($already) { return $false }
  $newPath = if ($userPath.TrimEnd(';')) { "$($userPath.TrimEnd(';'));$dir" } else { $dir }
  [Environment]::SetEnvironmentVariable("Path", $newPath, "User")
  $env:Path = "$env:Path;$dir"
  return $true
}

$esLegacy = (Test-Path (Join-Path $InstallDir "pseint2rap")) `
  -or (Test-Path (Join-Path $InstallDir "pyproject.toml")) `
  -or (Test-Path (Join-Path $InstallDir "bin\pseint2rap.ps1"))
# la era mas vieja (proyecto PSeint-Rap) instalo en otra carpeta, con guion
$dirViejo = Join-Path $env:LOCALAPPDATA "PSeint-Rap"
if ((Test-Path (Join-Path $dirViejo "psc2rap")) `
    -or (Test-Path (Join-Path $dirViejo "pseint2rap")) `
    -or (Test-Path (Join-Path $dirViejo "pyproject.toml"))) {
  $esLegacy = $true
  Remove-Item -Recurse -Force $dirViejo
}
if (-not $esLegacy) {
  $pyCmd = Get-Command python -ErrorAction SilentlyContinue
  if (-not $pyCmd) { $pyCmd = Get-Command python3 -ErrorAction SilentlyContinue }
  if (-not $pyCmd) {
    $py = Get-Command py -ErrorAction SilentlyContinue
    if ($py) { $pyCmd = $py }
  }
  if ($pyCmd) {
    # pip avisa por stderr ("Package(s) not found"); PS 5.1 con EAP=Stop
    # lo convierte en error terminal: EAP baja solo para estas llamadas
    $eapPrev = $ErrorActionPreference
    $ErrorActionPreference = 'SilentlyContinue'
    $pipOut = & $pyCmd.Source -m pip show pseint2rap 2>$null
    if ($LASTEXITCODE -eq 0 -and $pipOut) { $esLegacy = $true }
    $ErrorActionPreference = $eapPrev
  }
}
if ($esLegacy) {
  Write-Step "Detectada una instalacion anterior de pseint2rap (Python); eliminandola por completo"
  if (Test-Path $InstallDir) { Remove-Item -Recurse -Force $InstallDir }
  if ($pyCmd) {
    $eapPrev = $ErrorActionPreference
    $ErrorActionPreference = 'SilentlyContinue'
    & $pyCmd.Source -m pip uninstall -y pseint2rap 2>$null | Out-Null
    $ErrorActionPreference = $eapPrev
    Write-Step "Paquete pip 'pseint2rap' desinstalado (si existia)"
  }
}

$bin = ""

# 1) release precompilado (autocontenido)
$arch = if ([Environment]::Is64BitOperatingSystem) { "x86_64" } else { "" }
if ($arch) {
  $asset = "psc2rap-windows-$arch.zip"
  $url = "https://github.com/$BinRepo/releases/latest/download/$asset"
  $tmpZip = Join-Path $env:TEMP $asset
  $tmpDir = Join-Path $env:TEMP "psc2rap_pkg"
  try {
    if (Test-Path $InstallDir) {
      Write-Step "Reemplazando instalacion existente en $InstallDir"
      Remove-Item -Recurse -Force $InstallDir
    }
    New-Item -ItemType Directory -Force -Path $InstallDir | Out-Null
    Write-Step "Descargando $asset (release mas reciente)"
    $urls = @(
      "https://github.com/$BinRepo/releases/latest/download/$asset"
    )
    try {
      $rel = Invoke-RestMethod -Uri "https://api.github.com/repos/$BinRepo/releases/latest" -TimeoutSec 15
      if ($rel.tag_name) {
        $urls += "https://github.com/$BinRepo/releases/download/$($rel.tag_name)/$asset"
      }
    } catch { Write-Warn2 "No pude consultar la API de releases; solo reintento directo." }
    $ok = $false
    $ultimoError = $null
    foreach ($u in $urls) {
      for ($i = 1; $i -le 3 -and -not $ok; $i++) {
        try {
          Write-Step "Descarga (intento $i): $u"
          Invoke-WebRequest -Uri $u -OutFile $tmpZip -UseBasicParsing
          $ok = $true
        } catch {
          $ultimoError = $_.Exception.Message
          Write-Warn2 "fallo: $ultimoError"
          Start-Sleep -Seconds (3 * $i)
        }
      }
      if ($ok) { break }
    }
    if (-not $ok) {
      throw "no se pudo descargar el asset. Descargalo a mano desde https://github.com/$BinRepo/releases/latest y descomprimelo en $InstallDir (ultimo error: $ultimoError)"
    }
    $tmpDir = Join-Path $env:TEMP "psc2rap_pkg"
    if (Test-Path $tmpDir) { Remove-Item -Recurse -Force $tmpDir }
    Expand-Archive -Path $tmpZip -DestinationPath $tmpDir
    $inner = Get-ChildItem -Path $tmpDir -Directory | Select-Object -First 1
    Copy-Item -Path (Join-Path $inner.FullName '*') -Destination $InstallDir -Recurse -Force
    $bin = Join-Path $InstallDir "psc2rap.exe"
  } catch {
    Write-Warn2 "No hay release precompilado disponible ($($_.Exception.Message))."
  }
}

if (-not $bin -or -not (Test-Path $bin)) {
  throw "No hay binario precompilado para esta maquina. Descargalo a mano desde https://github.com/$BinRepo/releases/latest"
}

& $bin -v
if ($LASTEXITCODE -ne 0) { throw "el binario no arranca" }

# 3) lanzador .cmd con PSC2RAP_HOME apuntando a los recursos
New-Item -ItemType Directory -Force -Path $BinDir | Out-Null
$cmd = @"
@echo off
set "PSC2RAP_HOME=%~dp0.."
"%~dp0..\psc2rap.exe" %*
"@
Set-Content -Path (Join-Path $BinDir "psc2rap.cmd") -Value $cmd -Encoding ASCII
Copy-Item (Join-Path $BinDir "psc2rap.cmd") (Join-Path $BinDir "pseint2rap.cmd") -Force
if (Add-ToUserPath $BinDir) { Write-Step "Agregado $BinDir al PATH de usuario" }

# colision con la era Python: si 'psc2rap' resuelve a otro lado (pip viejo,
# shim en Python\Scripts), esa version sigue ganando por el orden del PATH.
$eapPrev = $ErrorActionPreference
$ErrorActionPreference = 'SilentlyContinue'
$resuelto = (Get-Command psc2rap).Source
$ErrorActionPreference = $eapPrev
if ($resuelto -and ($resuelto -ne (Join-Path $BinDir "psc2rap.cmd"))) {
  Write-Warn2 "ATENCION: 'psc2rap' resuelve a $resuelto (instalacion vieja), no a $BinDir\psc2rap.cmd"
  Write-Warn2 "La version vieja sigue ganando por el orden del PATH; quitela ('pip uninstall pseint2rap') y reabra la terminal"
}

# 4) opcional: dependencias del coordinador IA y del examen (-i / -e)
$coordDir = Join-Path $InstallDir "coord"
if (Test-Path $coordDir) {
  $npm = Get-Command npm -ErrorAction SilentlyContinue
  if ($npm) {
    Write-Step "Instalando dependencias del coordinador (npm install en coord/)"
    Push-Location $coordDir
    # npm avisa por stderr; con EAP=Stop PS 5.1 lo trata como error
    $eapPrev = $ErrorActionPreference
    $ErrorActionPreference = 'SilentlyContinue'
    try {
      npm install --no-audit --no-fund 2>&1 | Out-Null
      if ($LASTEXITCODE -eq 0) { Write-Step "Coordinador listo" }
      else { Write-Warn2 "npm install fallo; el conversor funciona igual, solo faltara -i/-e" }
    } finally { Pop-Location; $ErrorActionPreference = $eapPrev }
  } else {
    Write-Warn2 "npm no encontrado: el conversor funciona igual, pero -i (coordinador) y -e (examen) necesitan 'npm install' en $coordDir"
  }
}

Write-Host ""
Write-Host "Listo. Abre una nueva terminal y ejecuta:" -ForegroundColor Green
Write-Host "  psc2rap --activate AXS-XXXX-XXXX-XXXX   (activar licencia)"
Write-Host "  psc2rap ruta\al\archivo.psc             (convertir)"
Write-Host "  psc2rap -h                              (ayuda completa)"
