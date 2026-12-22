# Crea usuarios de Active Directory a partir de un archivo CSV
# Uso: .\importar_usuarios.ps1 -Archivo .\usuarios_ejemplo.csv

param(
    [string]$Archivo = ".\usuarios_ejemplo.csv",
    [string]$Servidor = "benavides.com",
    [string]$Ruta = "OU=users,OU=marlonb,DC=benavides,DC=com"
)

# La clave inicial se pide al ejecutar, no se guarda en el script
$clave = Read-Host "Clave inicial para los usuarios" -AsSecureString

Import-Csv $Archivo -Delimiter ';' | ForEach-Object {
    New-ADUser -Server $Servidor `
        -UserPrincipalName $_.userPrincipalName `
        -SamAccountName $_.SamAccountName `
        -Name $_.Name `
        -DisplayName $_.Name `
        -GivenName $_.GivenName `
        -Surname $_.SurName `
        -Title $_.Title `
        -Company $_.Company `
        -Department $_.Department `
        -EmailAddress $_.EmailAddress `
        -Description $_.Description `
        -Country $_.Country `
        -Path $Ruta `
        -AccountPassword $clave `
        -Enabled $true `
        -PasswordNeverExpires $false `
        -ChangePasswordAtLogon $true `
        -PassThru
}
