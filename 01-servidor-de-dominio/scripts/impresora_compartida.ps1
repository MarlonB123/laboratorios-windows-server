# Instala el servidor de impresion y comparte una impresora
# El puerto PORT_HP_Laser debe existir antes de ejecutar

Install-WindowsFeature Print-Services
Import-Module PrintManagement

Add-Printer -Name "HP-LaserJet" -DriverName "Generic / Text Only" -PortName "PORT_HP_Laser" -Shared -ShareName "HP_Laser"

# Revisar las impresoras compartidas
Get-Printer | Where-Object { $_.Shared -eq $true }
