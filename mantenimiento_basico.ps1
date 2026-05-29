# Script básico de limpieza y reporte para Help Desk
Write-Host "Iniciando mantenimiento preventivo..." -ForegroundColor Cyan

# 1. Limpiar archivos temporales de usuario
Write-Host "Limpiando archivos temporales..."
Remove-Item -Path "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue

# 2. Obtener información de red básica
Write-Host "Obteniendo configuración de red..."
ipconfig | Select-String "IPv4 Address", "Default Gateway"

# 3. Listar los procesos que consumen más CPU
Write-Host "Reporte de procesos principales:"
Get-Process | Sort-Object CPU -Descending | Select-Object -First 5 -Property Id, ProcessName, CPU

Write-Host "Mantenimiento finalizado con éxito." -ForegroundColor Green
