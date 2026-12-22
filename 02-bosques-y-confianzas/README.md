# Bosques y relaciones de confianza

Laboratorio con varios dominios que se comunican entre sí, como pasa en una empresa con sucursales o que trabaja con otra organización.

```mermaid
flowchart TD
    subgraph S["Bosque ABGV.local"]
        A[ABGV.local] <-->|bidireccional| B[child.ABGV.local]
        A <-->|bidireccional| C[Child-2.ABGV.local]
        B <-->|acceso directo| C
    end
    A -->|confía en| E[externo.local]
```

## Dominios

El dominio raíz es `ABGV.local` y tiene dos dominios hijos. `externo.local` está en otro bosque.

![Dominios del bosque](img/dominios.png)

## Tipos de confianza

| Tipo | Entre quiénes | Qué permite |
|---|---|---|
| Bidireccional | Raíz y dominios hijos | Se crea sola al agregar un dominio al bosque |
| Transitiva | Los tres dominios de ABGV | Los dos hijos confían entre sí a través de la raíz |
| Externa, de una sola vía | ABGV.local confía en externo.local | Los usuarios de externo.local pueden recibir acceso a recursos de ABGV.local, pero no al revés |

![Confianza transitiva](img/confianza-transitiva.png)
![Confianza externa](img/confianza-externa.png)

## Seguridad y auditoría

- Contraseñas de mínimo 12 caracteres, con complejidad y cambio cada 90 días
- Bloqueo de la cuenta por 30 minutos tras 5 intentos fallidos
- Registro de inicios de sesión, acceso a objetos y cambios de políticas, tanto correctos como fallidos

![Política de contraseñas](img/contrasenas.png)
![Auditoría](img/auditoria.png)

## Autores

Trabajo en grupo de Marlon Benavides, Martin Andrade, Cesar Garnica y Jose Villavicencio.
