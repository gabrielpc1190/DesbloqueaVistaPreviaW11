@echo off
:: ==========================================
:: LANZADOR PARA DESBLOQUEO SEGURO
:: Autor: Programador Gabriel
:: Función: Ejecuta el script .ps1 con permisos
:: ==========================================

echo Iniciando el Asistente de Desbloqueo...
echo Por favor espere...

:: Ejecuta PowerShell en modo Bypass solo para este archivo
:: "%~dp0" asegura que busque el archivo en la misma carpeta donde está este lanzador
PowerShell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0DesbloquearSeguros.ps1"

:: Si hubo un error grave fuera de PowerShell, esto permite leerlo
if %ERRORLEVEL% NEQ 0 (
    echo.
    echo [ERROR CRITICO] No se pudo iniciar el script.
    echo Asegurese de que 'DesbloquearSeguros.ps1' este en la misma carpeta.
    pause
)