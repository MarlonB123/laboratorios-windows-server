# Servidor de dominio

Servidor con Windows Server 2022 que administra los usuarios, equipos y servicios de una red pequeña. El dominio del laboratorio es `benavides.com`.

![Roles instalados](img/roles-servidor.png)

## Usuarios y equipos

- Creación masiva de usuarios desde un archivo CSV con PowerShell: [importar_usuarios.ps1](scripts/importar_usuarios.ps1)
- Grupos para administrativos, operaciones e IT
- Delegación de tareas al grupo de IT, para no usar siempre la cuenta de administrador
- Equipo cliente unido al dominio y ubicado en su unidad organizativa

![Equipo dentro del dominio](img/equipo-en-dominio.png)

## Políticas de grupo (GPO)

| Política | Qué hace |
|---|---|
| Contraseñas | Mínimo 12 caracteres, complejidad y cambio cada 90 días |
| Bloqueo de cuentas | 5 intentos fallidos bloquean la cuenta 30 minutos |
| Software | Limita la instalación de programas en los equipos |
| Fondo de pantalla | El mismo para todos los equipos |
| Símbolo del sistema | Bloqueado para los usuarios |
| Impresoras | Conecta la impresora compartida |

![Política de contraseñas](img/politica-contrasenas.png)
![Bloqueo de cuentas](img/bloqueo-cuentas.png)
![GPO de los equipos](img/gpo-equipos.png)
![Bloqueo del símbolo del sistema](img/gpo-cmd.png)

## Red

- **DHCP:** rango 192.168.20.129 a 192.168.20.158 con máscara /27. Se excluye la IP del servidor y cada dirección se renueva a los 3 días.
- **DNS:** zona directa para `benavides.com` y zona inversa para 192.168.20.0

![Rango de DHCP](img/dhcp-rango.png)
![Zona directa de DNS](img/dns-directa.png)

## Servicios

**FTP:** sitio en IIS para compartir instaladores. No permite acceso anónimo, solo entra el grupo `FTPuser`. En una empresa convendría usar FTPS, porque FTP no cifra las claves.

![Permisos del FTP](img/ftp-permisos.png)

**Impresoras:** servidor de impresión instalado y configurado con PowerShell: [impresora_compartida.ps1](scripts/impresora_compartida.ps1)

![Impresora compartida](img/impresora.png)

**Parches:** tarea programada que instala las actualizaciones todos los días a las 3:00: [programar_parches.ps1](scripts/programar_parches.ps1)

![Tarea programada](img/parches.png)

**WSUS:** instalación del rol y selección de idiomas y tipos de actualización.

![Clasificaciones de WSUS](img/wsus.png)
