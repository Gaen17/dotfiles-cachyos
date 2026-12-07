#!/usr/bin/env bash
# Dotfiles installer for CachyOS: Hyprland + Noctalia, gaming apps, terminal and Gentle AI/OpenCode.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.config/dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

PACKAGES=(
    # Hyprland + Noctalia (official CachyOS setup)
    cachyos-hypr-noctalia
    # Tools used by the keybinds
    hyprshot playerctl pavucontrol
    # Noctalia plugins: screen recorder and update checker
    gpu-screen-recorder pacman-contrib paru
    # Gaming: Steam, Heroic, Lutris, Faugus, MangoHud, Gamescope, Proton-CachyOS, Wine
    cachyos-gaming-meta cachyos-gaming-applications gamemode lib32-gamemode
    # Apps
    zen-browser-bin vesktop-bin obs-studio mpv qbittorrent
    # Terminal
    fish starship eza zoxide kitty
    # OpenCode + what Gentle AI needs
    opencode git curl nodejs npm
)

info() { printf '\n\033[1;35m==> %s\033[0m\n' "$*"; }

if [[ $EUID -eq 0 ]]; then
    echo "No ejecutes este script con sudo ni como root. Ejecútalo como tu usuario normal." >&2
    exit 1
fi
if ! command -v pacman &> /dev/null; then
    echo "Este script es solo para CachyOS (o Arch Linux)." >&2
    exit 1
fi

# Vesktop may already come from the AUR or Flatpak; requesting the repo build would conflict or duplicate it
if pacman -Qi vesktop &> /dev/null || flatpak list --app 2> /dev/null | grep -q dev.vencord.Vesktop; then
    filtered=()
    for p in "${PACKAGES[@]}"; do [[ $p == vesktop-bin ]] || filtered+=("$p"); done
    PACKAGES=("${filtered[@]}")
fi

info "Instalando paquetes (pacman pedirá tu contraseña y confirmación)"
echo "Si pregunta por un conflicto con cachyos-kde-settings, responde 's': KDE sigue funcionando."
sudo pacman -Syu --needed --disable-download-timeout "${PACKAGES[@]}"

# Removing cachyos-kde-settings also removes its SDDM files; without them the login
# screen falls back to X11 and can show a black screen. Restore CachyOS's KDE settings.
if [[ "$(readlink /etc/systemd/system/display-manager.service 2> /dev/null)" == */sddm.service && -x /usr/bin/kwin_wayland && ! -e /usr/lib/sddm/sddm.conf.d/zz-wayland.conf && ! -e /etc/sddm.conf.d/10-cachyos-kde.conf ]]; then
    info "Restaurando la configuración de la pantalla de inicio de sesión (SDDM)"
    sudo mkdir -p /etc/sddm.conf.d
    sudo tee /etc/sddm.conf.d/10-cachyos-kde.conf > /dev/null << 'EOF'
[General]
DisplayServer=wayland
GreeterEnvironment=QT_WAYLAND_SHELL_INTEGRATION=layer-shell

[Theme]
Current=breeze

[Wayland]
CompositorCommand=kwin_wayland --drm --no-lockscreen --no-global-shortcuts --locale1
EOF
fi

info "Copiando la configuración base de CachyOS para Hyprland (sin reemplazar archivos existentes)"
cp -r --update=none /etc/skel/. "$HOME/"

# Copy every file of a repo folder into a destination, backing up files that differ.
install_tree() {
    local src="$1" dest_root="$2" backup_root="$3"
    cd "$src"
    while IFS= read -r -d '' file; do
        rel="${file#./}"
        dest="$dest_root/$rel"
        if [[ -e "$dest" ]] && ! cmp -s "$file" "$dest"; then
            mkdir -p "$backup_root/$(dirname "$rel")"
            cp -a "$dest" "$backup_root/$rel"
        fi
        mkdir -p "$(dirname "$dest")"
        cp "$file" "$dest"
        echo "  $rel"
    done < <(find . -type f -print0)
}

info "Copiando las configuraciones de este repo (respaldo en $BACKUP_DIR)"
install_tree "$REPO_DIR/config" "$HOME/.config" "$BACKUP_DIR"
install_tree "$REPO_DIR/local/share" "$HOME/.local/share" "$BACKUP_DIR/local-share"

info "Instalando Gentle AI y OpenCode"
if [[ ! -x "$HOME/.local/bin/gentle-ai" ]]; then
    curl -fsSL https://raw.githubusercontent.com/Gentleman-Programming/gentle-ai/main/scripts/install.sh | bash -s -- --dir "$HOME/.local/bin"
fi
"$HOME/.local/bin/gentle-ai" install --agents opencode

if [[ -n "${HYPRLAND_INSTANCE_SIGNATURE:-}" ]] && command -v hyprctl &> /dev/null; then
    hyprctl reload > /dev/null
fi

# Plugins listed in config/noctalia/config.toml; enabling them here applies them right away
if pgrep -x noctalia > /dev/null; then
    for plugin in kenn/keybind-cheatsheet yuuto/arch-updater noctalia/screen_recorder gaen17/stand-up; do
        noctalia msg plugins enable "$plugin" > /dev/null || echo "  No se pudo activar $plugin; actívalo en Super + Z → Plugins."
    done
    noctalia msg config-reload > /dev/null
fi

info "¡Listo!"
cat << 'EOF'
- Si estás en KDE: cierra sesión y en la pantalla de inicio elige "Hyprland (uwsm-managed)".
- Toca solo la tecla Super para abrir el lanzador de aplicaciones.
- Abre una terminal nueva para usar el nuevo prompt y OpenCode (comando: opencode).
- Tus archivos anteriores quedaron respaldados en ~/.config/dotfiles-backup-*.
EOF
