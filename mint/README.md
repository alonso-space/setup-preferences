# cloning_my_pc

Scripts y apuntes para dejar mi Linux Mint XFCE como me gusta.

## Antes de ejecutar

**Lee cada script antes de correrlo.** Están pensados para mi equipo y se usan bajo tu responsabilidad.

| Script | Qué hace | Cuidado |
| --- | --- | --- |
| `debloat_mint_xfce.sh` | Desinstala aplicaciones | Borra perfiles de Firefox y Thunderbird, sin vuelta atrás |
| `selfbloat_mint_xfce.sh` | Instala mis programas | Ejecuta instaladores descargados de internet |
| `custom_grub.sh` | Ajusta el menú de arranque | Oculta otros sistemas en dual boot |
| `fullmaint.sh` | Actualiza, limpia y analiza con ClamAV | Activa el firewall y mueve detecciones a cuarentena |
| `mkswap.sh` | Crea un swap de 4 GB | Modifica `/etc/fstab` |

`self_help/` contiene guías. La mayoría solo imprime instrucciones, pero `fix_wifi.sh` sí ejecuta cambios.

`custom_vsc.json` es mi configuración de VS Code y `example.desktop` es una plantilla de lanzador.

