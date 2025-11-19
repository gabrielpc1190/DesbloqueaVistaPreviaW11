# ==========================================
# SCRIPT DE DESBLOQUEO RECURSIVO SEGURO (V4 - AutoCierre)
# Autor: Asistente Programador Gabriel
# ==========================================

# CORRECCIÓN DE CARACTERES: Forzamos la consola a usar UTF-8
$OutputEncoding = [Console]::OutputEncoding = [System.Text.Encoding]::UTF8

# 1. DEFINICIÓN DE RUTAS A ESCANEAR
$listaRutas = @(
    (Join-Path $env:USERPROFILE "Desktop"),
    (Join-Path $env:USERPROFILE "Documents"),
    (Join-Path $env:USERPROFILE "Downloads")
)

# Agregamos OneDrive dinámicamente
if ($env:OneDrive -and (Test-Path $env:OneDrive)) {
    $listaRutas += $env:OneDrive
    Write-Host "Detectado OneDrive: Se incluirá en el escaneo." -ForegroundColor Cyan
}

# 2. DEFINICIÓN DE LA LISTA BLANCA (WHITELIST)
$extensionesSeguras = @(
    ".pdf", ".docx", ".doc", ".xlsx", ".xls", 
    ".pptx", ".ppt", ".jpg", ".jpeg", ".png", 
    ".bmp", ".txt", ".csv", ".rtf"
)

# Mensaje de inicio
Write-Host "Iniciando proceso de desbloqueo SEGURO..." -ForegroundColor Cyan
Write-Host "--------------------------------------------------"

# Eliminamos rutas duplicadas
$listaRutas = $listaRutas | Select-Object -Unique

foreach ($ruta in $listaRutas) {
    if (Test-Path $ruta) {
        Write-Host "Escaneando: $ruta ..." -NoNewline

        try {
            $archivos = Get-ChildItem -Path $ruta -Recurse -File -ErrorAction SilentlyContinue
            
            $archivosAProcesar = $archivos | Where-Object { 
                $extensionesSeguras -contains $_.Extension.ToLower() 
            }

            if ($archivosAProcesar) {
                $archivosAProcesar | Unblock-File -ErrorAction SilentlyContinue
                Write-Host " [Procesado]" -ForegroundColor Green
            }
            else {
                Write-Host " [Nada nuevo]" -ForegroundColor Gray
            }
        }
        catch {
            Write-Host " [Info]" -ForegroundColor DarkGray
        }
    }
}

Write-Host "--------------------------------------------------"
Write-Host "COMPLETADO. Cerrando en 3 segundos..." -ForegroundColor Yellow
Start-Sleep -Seconds 3