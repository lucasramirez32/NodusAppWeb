<#
.SYNOPSIS
    Script de despliegue a Produccion (DigitalOcean) para NodusAppWeb (nodusapp.com.ar).
.DESCRIPTION
    Ejecuta el ciclo completo de despliegue en el Droplet compartido (68.183.126.230):
      1. Verificacion de clave SSH y estado Git.
      2. Sincronizacion con GitHub (git push origin main).
      3. Transferencia segura mediante git bundle + scp hacia /root/NodusAppWeb.
      4. Configuracion de Nginx (/root/NodusAppWeb/nginx/nodusapp.conf) y emision opcional de SSL (-SetupSsl).
      5. Validacion nginx -t, recarga sin downtime y healthcheck HTTP/HTTPS.
.PARAMETER SetupSsl
    Fuerza la instalacion temporal HTTP, emision del certificado Let's Encrypt via Certbot y activacion HTTPS.
.PARAMETER NonInteractive
    Evita prompts interactivos y commitea cambios pendientes automaticamente.
.PARAMETER CommitMessage
    Mensaje de commit personalizado si hay cambios locales sin commitear.
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File scripts/deploy.ps1 -SetupSsl -NonInteractive
.EXAMPLE
    powershell -ExecutionPolicy Bypass -File scripts/deploy.ps1 -NonInteractive
#>

[CmdletBinding()]
param(
    [switch]$SetupSsl,
    [switch]$NonInteractive,
    [string]$CommitMessage,
    [string]$ServerHost = "68.183.126.230",
    [string]$ServerUser = "root",
    [string]$SshKeyPath = "$HOME\.ssh\id_foyke_do",
    [string]$Domain = "nodusapp.com.ar",
    [string]$SslEmail = "lucasramirez32@gmail.com"
)

$OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
$ErrorActionPreference = "Stop"
$env:GIT_TERMINAL_PROMPT = "0"

$sshCommonOpts = @(
    "-i", $SshKeyPath,
    "-o", "BatchMode=yes",
    "-o", "StrictHostKeyChecking=no",
    "-o", "ConnectTimeout=15",
    "-o", "ServerAliveInterval=15",
    "-o", "ServerAliveCountMax=4"
)

function Write-Step {
    param([string]$Text)
    Write-Host "`n========================================================" -ForegroundColor DarkCyan
    Write-Host " $Text" -ForegroundColor Cyan
    Write-Host "========================================================" -ForegroundColor DarkCyan
}

function Write-Success {
    param([string]$Text)
    Write-Host "  [OK] $Text" -ForegroundColor Green
}

function Write-WarningMsg {
    param([string]$Text)
    Write-Host "  [!] $Text" -ForegroundColor Yellow
}

function Write-ErrorMsg {
    param([string]$Text)
    Write-Host "  [X] $Text" -ForegroundColor Red
}

$startTime = Get-Date
$TargetUrl = "https://$Domain"

Write-Host @"
  _   _           _             _              __        __   _     
 | \ | | ___   __| |_   _ ___  / \   _ __  _ __\ \      / /__| |__  
 |  \| |/ _ \ / _`` | | | / __|/ _ \ | '_ \| '_ \ \ /\ / / _ \ '_ \ 
 | |\  | (_) | (_| | |_| \__ / ___ \| |_) | |_) \ V  V /  __/ |_) |
 |_| \_|\___/ \__,_|\__,_|___/_/   \_\ .__/| .__/ \_/\_/ \___|_.__/ 
                                     |_|   |_|                      
       DESPLIEGUE A PRODUCCION -> $TargetUrl ($ServerHost)
"@ -ForegroundColor DarkGreen

# -------------------------------------------------------------
# 1. VERIFICACIONES PRE-VUELO
# -------------------------------------------------------------
Write-Step "1/5. Verificaciones Pre-vuelo"

if (-not (Test-Path $SshKeyPath)) {
    Write-ErrorMsg "No se encontro la clave SSH en: $SshKeyPath"
    exit 1
}
Write-Success "Clave SSH detectada ($SshKeyPath)"

$gitStatus = git status --porcelain
if ($gitStatus) {
    $msg = if ($CommitMessage) { $CommitMessage } elseif ($NonInteractive) { "chore(deploy): update NodusAppWeb landing" } else { $null }
    if ($msg) {
        Write-Host "Cambios locales detectados. Realizando commit..." -ForegroundColor Yellow
        git add -A
        git commit -m "$msg"
        if ($LASTEXITCODE -ne 0) {
            Write-ErrorMsg "Error al realizar git commit."
            exit 1
        }
        Write-Success "Cambios comiteados: '$msg'"
    } else {
        Write-WarningMsg "Hay archivos modificados sin commitear."
        git status --short
        exit 1
    }
} else {
    Write-Success "Arbol de trabajo Git limpio"
}

$currentBranch = (git branch --show-current).Trim()
if ($currentBranch -ne "main") {
    Write-WarningMsg "Rama activa: '$currentBranch' (se esperaba 'main')."
    if (-not $NonInteractive) {
        $confirmBranch = Read-Host "Continuar desplegando desde '$currentBranch'? (s/N)"
        if ($confirmBranch -notmatch "^[sSyY]$") {
            exit 0
        }
    }
} else {
    Write-Success "Rama activa: main"
}

# -------------------------------------------------------------
# 2. SINCRONIZACION CON GITHUB
# -------------------------------------------------------------
Write-Step "2/5. Sincronizacion con GitHub"

git push origin $currentBranch
if ($LASTEXITCODE -ne 0) {
    Write-ErrorMsg "Fallo al ejecutar 'git push origin $currentBranch'."
    exit 1
}
Write-Success "Repositorio remoto actualizado en GitHub"

# -------------------------------------------------------------
# 3. TRANSFERENCIA DEL CODIGO AL DROPLET
# -------------------------------------------------------------
Write-Step "3/5. Transferencia al Droplet ($ServerHost)"

$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$bundleFile = Join-Path $env:TEMP "nodus_deploy_${timestamp}.bundle"

git bundle create "$bundleFile" $currentBranch
if ($LASTEXITCODE -ne 0) {
    Write-ErrorMsg "Error al generar el paquete git bundle."
    exit 1
}

& scp @sshCommonOpts "$bundleFile" "${ServerUser}@${ServerHost}:/tmp/nodus_deploy.bundle"
$scpExit = $LASTEXITCODE
Remove-Item -Force "$bundleFile" -ErrorAction SilentlyContinue
if ($scpExit -ne 0) {
    Write-ErrorMsg "Error al transferir el bundle por SCP (codigo $scpExit)."
    exit 1
}

$syncRemoteCmd = "mkdir -p /root/NodusAppWeb /root/NodusAppWeb/nginx && cd /root/NodusAppWeb && if [ ! -d .git ]; then git init -b $currentBranch; fi && git fetch /tmp/nodus_deploy.bundle $currentBranch && git checkout -B $currentBranch FETCH_HEAD && rm -f /tmp/nodus_deploy.bundle"
& ssh @sshCommonOpts "$ServerUser@$ServerHost" "$syncRemoteCmd"
if ($LASTEXITCODE -ne 0) {
    Write-ErrorMsg "Error al sincronizar /root/NodusAppWeb en el servidor."
    exit 1
}
Write-Success "Codigo sincronizado en /root/NodusAppWeb"

# -------------------------------------------------------------
# 4. CONFIGURACION NGINX Y CERTIFICADO SSL
# -------------------------------------------------------------
Write-Step "4/5. Configuracion de Nginx y SSL ($Domain)"

$checkMountsCmd = "docker exec foyke-web test -d /etc/nginx/nodus-enabled && docker exec foyke-web test -d /usr/share/nginx/nodus"
& ssh @sshCommonOpts "$ServerUser@$ServerHost" "$checkMountsCmd"
if ($LASTEXITCODE -ne 0) {
    Write-ErrorMsg "El contenedor foyke-web aun no tiene montados /etc/nginx/nodus-enabled y /usr/share/nginx/nodus."
    Write-Host "Desplega primero los cambios de docker/docker-compose.yml y docker/nginx.conf desde el repo FOYKE." -ForegroundColor Yellow
    exit 1
}

& ssh @sshCommonOpts "$ServerUser@$ServerHost" "test -f /etc/letsencrypt/live/$Domain/fullchain.pem"
$hasCert = ($LASTEXITCODE -eq 0)

if ($SetupSsl -or -not $hasCert) {
    Write-Host "Activando configuracion HTTP temporal para validacion ACME..." -ForegroundColor Yellow
    $httpCmd = "cp /root/NodusAppWeb/deploy/nginx-nodusapp-http.conf /root/NodusAppWeb/nginx/nodusapp.conf && docker exec foyke-web nginx -t && docker exec foyke-web nginx -s reload"
    & ssh @sshCommonOpts "$ServerUser@$ServerHost" "$httpCmd"
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorMsg "Fallo al aplicar configuracion HTTP temporal en Nginx."
        exit 1
    }

    Write-Host "Emitiendo certificado SSL con Certbot para $Domain y www.$Domain..." -ForegroundColor Cyan
    $certbotCmd = "certbot certonly --webroot -w /root/NodusAppWeb/web -d $Domain -d www.$Domain --non-interactive --agree-tos -m $SslEmail"
    & ssh @sshCommonOpts "$ServerUser@$ServerHost" "$certbotCmd"
    if ($LASTEXITCODE -ne 0) {
        Write-ErrorMsg "Fallo Certbot al emitir el certificado SSL. Verifica que los registros A de DNS apunten a $ServerHost."
        exit 1
    }
    Write-Success "Certificado SSL emitido correctamente"
}

$sslCmd = "cp /root/NodusAppWeb/deploy/nginx-nodusapp-ssl.conf /root/NodusAppWeb/nginx/nodusapp.conf && docker exec foyke-web nginx -t && docker exec foyke-web nginx -s reload"
& ssh @sshCommonOpts "$ServerUser@$ServerHost" "$sslCmd"
if ($LASTEXITCODE -ne 0) {
    Write-ErrorMsg "Fallo al activar configuracion HTTPS en Nginx."
    exit 1
}
Write-Success "Virtual host HTTPS activo y recargado en foyke-web"

# -------------------------------------------------------------
# 5. HEALTHCHECK
# -------------------------------------------------------------
Write-Step "5/5. Healthcheck ($TargetUrl)"

Start-Sleep -Seconds 3
$healthy = $false
for ($i = 1; $i -le 4; $i++) {
    try {
        $resp = Invoke-WebRequest -Uri "$TargetUrl" -UseBasicParsing -TimeoutSec 10 -Method Get
        if ($resp.StatusCode -ge 200 -and $resp.StatusCode -lt 400) {
            $healthy = $true
            break
        }
    } catch {
        Write-Host "  Reintentando healthcheck ($i/4)..." -ForegroundColor DarkGray
        Start-Sleep -Seconds 3
    }
}

$elapsed = [Math]::Round(((Get-Date) - $startTime).TotalSeconds, 1)

if ($healthy) {
    Write-Host "`n========================================================" -ForegroundColor Green
    Write-Host "  [OK] DESPLIEGUE COMPLETADO EN ${elapsed}s" -ForegroundColor Green
    Write-Host "  Sitio Web: $TargetUrl" -ForegroundColor Cyan
    Write-Host "========================================================`n" -ForegroundColor Green
} else {
    Write-ErrorMsg "No se pudo verificar respuesta HTTP 200 en $TargetUrl."
    exit 1
}
