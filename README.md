# dotfiles-cachyos

Configuración para **CachyOS** con **Hyprland + Noctalia**, pensada para jugar: apps de gaming, atajos de teclado, terminal y OpenCode, todo con un solo comando.

## Instalación

```bash
git clone https://github.com/Gaen17/dotfiles-cachyos.git ~/dotfiles-cachyos && ~/dotfiles-cachyos/install.sh
```

Ejecútalo como tu usuario normal (sin `sudo`). Te pedirá tu contraseña y confirmación para instalar los paquetes.

Funciona tanto si instalaste CachyOS con KDE Plasma como con Hyprland. Si vienes de KDE, KDE sigue instalado: en la pantalla de inicio de sesión puedes elegir **Plasma** o **Hyprland (uwsm-managed)**.

## Qué instala

| Grupo | Paquetes |
|---|---|
| Escritorio | Hyprland + Noctalia (configuración oficial de CachyOS) |
| Plugins de Noctalia | Lista de atajos, grabación de pantalla, aviso de actualizaciones, recordatorio para pararse |
| Gaming | Steam, Heroic, Lutris, Faugus, MangoHud, Gamescope, GameMode, Proton-CachyOS, Wine |
| Apps | Zen Browser, Vesktop, OBS Studio, mpv, qBittorrent |
| Terminal | kitty, fish, starship, eza, zoxide |
| IA | OpenCode + Gentle AI |

## Qué configura

- **Atajos de teclado** (`hypr/config/binds.lua`)
- **Reglas de ventanas** (`hypr/config/windowrules.lua`): los juegos de Steam se abren en su propio escritorio de gaming, sin interrumpir lo que estás haciendo. Dolphin se acomoda en mosaico como las demás ventanas, en lugar de flotar encima.
- **Teclado latinoamericano** (`hypr/config/inputs.lua`): la `@` sale con `AltGr + Q`. Si tu teclado es de España, cambia `latam` por `es`.
- **Barra de Noctalia** (`noctalia/config.toml`): barra flotante con reloj y música al centro, uso de RAM y temperatura, grabación, bandeja y sistema. Dock a la derecha que aparece al acercar el mouse.
- **Terminal**: prompt de starship, kitty transparente y atajos de git.

Antes de reemplazar cualquier archivo, el script guarda una copia en `~/.config/dotfiles-backup-<fecha>/`.

## Atajos principales

`Super` es la tecla de Windows.

| Atajo | Acción |
|---|---|
| `Super` (tocar sola) | Lanzador de aplicaciones |
| `Super + Enter` | Terminal |
| `Super + W` | Navegador |
| `Super + E` | Archivos |
| `Super + Q` | Cerrar ventana |
| `Super + X` | Minimizar la ventana activa. Para recuperarla: `Super + S` muestra las minimizadas, haz clic en una y vuelve a pulsar `Super + X` |
| `Super + D` / `Super + F` | Maximizar / pantalla completa |
| `Super + 1…0` | Cambiar de escritorio |
| `Super + Alt + 1…0` | Enviar la ventana a otro escritorio |
| `Super + H` | Mostrar el escritorio vacío (repetir para volver) |
| `Super + Tab` | Cambiar de ventana |
| `Super + A` | Elegir fondo de pantalla |
| `Super + Z` | Ajustes de Noctalia |
| `Super + N` | Centro de control |
| `Super + V` | Historial del portapapeles |
| `Super + .` | Emojis |
| `Super + Shift + S` | Captura de una región (se copia al portapapeles) |
| `Super + Shift + W` | Captura de una ventana |
| `Super + Print` | Captura de toda la pantalla (se guarda en Imágenes) |
| `Print` | Captura con anotaciones |
| `Super + Shift + R` | Empezar / detener grabación de pantalla |
| `Super + F1` | Ver todos los atajos |
| `Super + L` | Bloquear pantalla |
| `Ctrl + Alt + Supr` | Menú de sesión (cerrar sesión, apagar) |

## Diagnóstico

Para revisar el arranque (Limine, dual boot), Secure Boot para Fortnite, el escritorio, el micrófono y los discos:

```bash
bash ~/dotfiles-cachyos/doctor.sh
```

No usa `sudo` ni cambia nada. Guarda el informe en `~/diagnostico-<fecha>.txt` para compartirlo.

## Consejo para juegos

No instales juegos de Steam ni prefijos de Wine/Proton en particiones **NTFS** (las de Windows). Proton funciona mal ahí. Usa tu partición de Linux.
