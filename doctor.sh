#!/usr/bin/env bash
# Read-only system report for CachyOS: boot, Secure Boot/EAC, desktop, audio, disks.
# Needs no sudo and changes nothing. The report is also saved to ~/diagnostico-<date>.txt.

REPORT="$HOME/diagnostico-$(date +%Y%m%d-%H%M).txt"
exec > >(tee "$REPORT") 2>&1

section() { printf '\n===== %s =====\n' "$*"; }
item() { printf '%-26s %s\n' "$1:" "${2:-?}"; }
pkg() { local v; v=$(pacman -Q "$1" 2> /dev/null) || return 1; echo "${v#* }"; }
has() { command -v "$1" &> /dev/null; }
dmi() { cat "/sys/class/dmi/id/$1" 2> /dev/null; }

section "Sistema"
item "Distro" "$(. /etc/os-release && echo "$PRETTY_NAME")"
item "Kernel" "$(uname -r)"
item "Kernels instalados" "$(pacman -Qq 2> /dev/null | grep -E '^linux-cachyos[a-z-]*$|^linux$|^linux-lts$|^linux-zen$' | grep -v -- '-headers' | tr '\n' ' ')"
item "Sesión actual" "${XDG_CURRENT_DESKTOP:-?} (${XDG_SESSION_TYPE:-?})"
item "Shell de inicio" "$(basename "$(getent passwd "$USER" | cut -d: -f7)")"
item "Shell de esta terminal" "$(ps -o comm= -p "$PPID" 2> /dev/null)"
item "Última actualización" "$(grep -E 'starting full system upgrade' /var/log/pacman.log 2> /dev/null | tail -1 | cut -c2-17)"

section "Hardware (para buscar opciones de la BIOS)"
item "Fabricante" "$(dmi sys_vendor)"
item "Modelo" "$(dmi product_name) $(dmi product_version)"
item "Placa" "$(dmi board_vendor) $(dmi board_name)"
item "BIOS" "$(dmi bios_vendor) $(dmi bios_version) ($(dmi bios_date))"
item "CPU" "$(lscpu | sed -n 's/^Model name: *//p; s/^Nombre del modelo: *//p' | head -1)"
item "GPU" "$(lspci | grep -iE 'vga|3d|display' | cut -d: -f3- | sed 's/^ //' | tr '\n' ';')"
item "RAM" "$(free -h | awk '/^(Mem|Mem\.):/ {print $2}')"

section "Arranque"
if [[ -d /sys/firmware/efi ]]; then item "Firmware" "UEFI"; else item "Firmware" "BIOS antigua (Legacy) - EAC no funcionará"; fi
loaders=""
[[ -n "$(pkg limine)" ]] && loaders+="limine "
has bootctl && bootctl is-installed &> /dev/null && loaders+="systemd-boot "
[[ -n "$(pkg grub)" ]] && loaders+="grub "
[[ -n "$(pkg refind)" ]] && loaders+="refind "
item "Gestor de arranque" "${loaders:-no detectado}"
item "limine-snapper-sync" "$(pkg limine-snapper-sync || echo "no instalado")"
if has efibootmgr; then
    item "Orden de arranque" "$(efibootmgr 2> /dev/null | sed -n 's/^BootOrder: //p')"
    efibootmgr 2> /dev/null | grep -E '^Boot[0-9A-F]{4}' | sed -E 's/\t.*//; s/^/    /'
    efibootmgr 2> /dev/null | grep -qi 'windows' && item "Dual boot con Windows" "sí (hay entrada de Windows Boot Manager)"
fi
item "Opciones del kernel" "$(cat /proc/cmdline)"

section "Fortnite / Easy Anti-Cheat v2 (requisitos)"
sb=$(od -An -t u1 /sys/firmware/efi/efivars/SecureBoot-* 2> /dev/null | awk '{print $NF}')
sm=$(od -An -t u1 /sys/firmware/efi/efivars/SetupMode-* 2> /dev/null | awk '{print $NF}')
item "Secure Boot" "$([[ $sb == 1 ]] && echo activado || echo desactivado)"
item "Setup Mode" "$([[ $sm == 1 ]] && echo activado || echo desactivado)"
if [[ -e /sys/class/tpm/tpm0 ]]; then item "TPM" "sí (versión $(cat /sys/class/tpm/tpm0/tpm_version_major 2> /dev/null))"; else item "TPM" "no detectado (activar fTPM en la BIOS)"; fi
if [[ -n "$(ls -A /sys/class/iommu 2> /dev/null)" ]]; then item "IOMMU" "activado"; else item "IOMMU" "no detectado (activar AMD-Vi/IOMMU o VT-d en la BIOS)"; fi
item "Lockdown" "$(cat /sys/kernel/security/lockdown 2> /dev/null || echo 'no legible sin sudo')"
item "cachyos-settings" "$(pkg cachyos-settings) (eac-setup necesita 1.4.4 o más)"
item "linux-cachyos-eac" "$(pkg linux-cachyos-eac || echo "no instalado")"
item "sbctl" "$(pkg sbctl || echo "no instalado")"
has eac-status && echo "    Para la revisión completa: sudo eac-status"

section "Escritorio"
item "Pantalla de inicio" "$(basename "$(readlink /etc/systemd/system/display-manager.service 2> /dev/null)" .service)"
item "Sesiones disponibles" "$(grep -h '^Name=' /usr/share/wayland-sessions/*.desktop /usr/share/xsessions/*.desktop 2> /dev/null | cut -d= -f2 | tr '\n' ';')"
item "cachyos-hypr-noctalia" "$(pkg cachyos-hypr-noctalia || echo "no instalado")"
item "cachyos-kde-settings" "$(pkg cachyos-kde-settings || echo 'no instalado')"
item "Paquetes de KDE" "$(pacman -Qq 2> /dev/null | grep -cE '^(plasma|kde|kwin|breeze|kscreen|kinfocenter|systemsettings|powerdevil|sddm-kcm|discover)')"
item "Hyprland" "$(pkg hyprland || echo "no instalado")"
item "Noctalia" "$(pkg noctalia || echo "no instalado") $(pgrep -x noctalia > /dev/null && echo '(corriendo)' || echo '(no está corriendo)')"
if [[ -n "${HYPRLAND_INSTANCE_SIGNATURE:-}" ]] && has hyprctl; then
    item "Distribución de teclado" "$(hyprctl getoption input:kb_layout 2> /dev/null | sed -n 's/^str: //p')"
    errs=$(hyprctl configerrors 2> /dev/null | grep -v "^\s*$" | tr "\n" " "); item "Errores en la config" "${errs:-ninguno}"
fi
item "Plugins de Noctalia" "$(noctalia msg plugins list 2> /dev/null | grep -w enabled | awk '{print $1}' | tr '\n' ' ')"

section "Audio (micrófono)"
if has wpctl; then
    item "Salida por defecto" "$(wpctl inspect @DEFAULT_AUDIO_SINK@ 2> /dev/null | sed -n 's/.*node.description = "\(.*\)"/\1/p' | head -1)"
    item "Micrófono por defecto" "$(wpctl inspect @DEFAULT_AUDIO_SOURCE@ 2> /dev/null | sed -n 's/.*node.description = "\(.*\)"/\1/p' | head -1)"
    item "Volumen del micrófono" "$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@ 2> /dev/null)"
fi

section "Discos"
df -h / /home 2> /dev/null | awk 'NR == 1 || !seen[$1]++'
lsblk -o NAME,FSTYPE,SIZE,MOUNTPOINTS 2> /dev/null | grep -vE '^(loop|zram)'
steam_libs=$(grep -oE '"path"[[:space:]]+"[^"]+"' "$HOME/.local/share/Steam/steamapps/libraryfolders.vdf" 2> /dev/null | cut -d'"' -f4)
for lib in $steam_libs; do
    fs=$(findmnt -no FSTYPE --target "$lib" 2> /dev/null)
    item "Biblioteca de Steam" "$lib ($fs)$([[ $fs == ntfs* || $fs == fuseblk ]] && echo ' <- NTFS: mover a la partición de Linux')"
done

section "Problemas del sistema"
v=$(systemctl --failed --no-legend --plain 2> /dev/null | awk '{print $1}' | tr '\n' ' '); item "Servicios con error" "${v:-ninguno}"
v=$(find /etc -name '*.pacnew' 2> /dev/null | tr '\n' ' '); item "Archivos .pacnew" "${v:-ninguno}"

printf '\nInforme guardado en: %s\n' "$REPORT"
