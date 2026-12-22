# Programa la instalacion diaria de actualizaciones de Windows
# El servidor se reinicia solo si una actualizacion lo pide

Install-Module -Name PSWindowsUpdate -Force
Import-Module PSWindowsUpdate

$Action = New-ScheduledTaskAction -Execute "PowerShell.exe" -Argument "Install-WindowsUpdate -AcceptAll -AutoReboot"
$Trigger = New-ScheduledTaskTrigger -Daily -At 03:00AM

Register-ScheduledTask -Action $Action -Trigger $Trigger -TaskName "ActualizarWindows" -Description "Instalación automática de parches" -User "SYSTEM" -RunLevel Highest

Get-ScheduledTask -TaskName "ActualizarWindows"
