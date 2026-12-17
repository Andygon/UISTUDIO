# Matar procesos previos
Get-Process -Name 'UIStudio' -ErrorAction SilentlyContinue | Stop-Process -Force
Start-Sleep 1

# Ejecutar UIStudio
$proc = Start-Process -FilePath 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src\UIStudio.exe' -PassThru
$proc | Select-Object Id, ProcessName, StartTime

Write-Host "Esperando 5 segundos..."
Start-Sleep 5

# Verificar si sigue corriendo
$proc2 = Get-Process -Name 'UIStudio' -ErrorAction SilentlyContinue
if ($proc2) {
    $proc2 | Select-Object Id, ProcessName, StartTime, Responding
    Write-Host "PROCESO ACTIVO"
} else {
    Write-Host "PROCESO TERMINADO"
}

# Verificar error.log
Get-ChildItem -Path 'C:\PRG\XDCODE\PRJ\UISTUDIO\Src' -Filter 'error.log' -ErrorAction SilentlyContinue | Select-Object LastWriteTime, Length