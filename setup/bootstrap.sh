#!/bin/bash
set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/lib.sh"

# AUR builds (makepkg) refuse to run as root
if [ "$EUID" -eq 0 ]; then
    echo "Error: run as a regular user with sudo access, not as root." >&2
    exit 1
fi

# ── install ───────────────────────────────────────────────────────────────────

bootstrap() {
    log "Updating system..."
    sudo pacman -Syu --noconfirm

    log "Installing prerequisites..."
    sudo pacman -S --needed --noconfirm base-devel git chezmoi

    if ! command -v yay &>/dev/null; then
        log "Installing yay..."
        tmp=$(mktemp -d)
        git clone https://aur.archlinux.org/yay.git "$tmp/yay"
        (cd "$tmp/yay" && makepkg -si --noconfirm)
        rm -rf "$tmp"
    fi

    log "Installing packages..."
    pkgs dev.txt | xargs yay -S --needed --noconfirm
}

# ── setup ─────────────────────────────────────────────────────────────────────

setup_dotfiles() {
    log "Setting up dotfiles..."
    if [ ! -d "$HOME/.local/share/chezmoi/.git" ]; then
        chezmoi init sandyspiers
    fi
    chezmoi apply
}

install_tpm() {
    log "Installing TPM..."
    if [ ! -d "$HOME/.tmux/plugins/tpm" ]; then
        git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"
    fi
    "$HOME/.tmux/plugins/tpm/bin/install_plugins"
}

setup_herdr() {
    # herdr's Claude hook (agent session restore), once per Claude account:
    # personal ~/.claude (cl) and work ~/.claude-work (clw). herdr needs the
    # dir to exist; making it before first login is fine, claude fills it in.
    log "Installing herdr Claude integration..."
    for d in "$HOME/.claude" "$HOME/.claude-work"; do
        mkdir -p "$d"
        CLAUDE_CONFIG_DIR="$d" herdr integration install claude
    done
}

create_dirs() {
    log "Creating ~/files/ directories..."
    for d in admin forks tools research projects scratch; do
        mkdir -p "$HOME/files/$d"
    done
}

setup_ssh_agent() {
    # no systemd (e.g. distrobox container) -> no user agent socket
    if [ ! -d /run/systemd/system ]; then
        log "No systemd; skipping ssh-agent socket..."
        return
    fi

    # socket-activated agent at $XDG_RUNTIME_DIR/ssh-agent.socket,
    # which ~/.bash_profile exports as SSH_AUTH_SOCK
    log "Enabling ssh-agent socket..."
    systemctl --user enable --now ssh-agent.socket
}

setup_mirrors() {
    # no systemd (e.g. distrobox container) -> keep manual mirror-update only
    if [ ! -d /run/systemd/system ]; then
        log "No systemd; skipping reflector timer..."
        return
    fi

    log "Configuring reflector timer..."
    sudo tee /etc/xdg/reflector/reflector.conf >/dev/null <<'EOF'
--save /etc/pacman.d/mirrorlist
--country Australia
--protocol https
--sort rate
--latest 20
EOF
    sudo systemctl enable --now reflector.timer
    sudo systemctl start reflector.service
}

# ── main ──────────────────────────────────────────────────────────────────────

export PATH="$HOME/.local/bin:$PATH"

bootstrap
setup_dotfiles
setup_herdr
install_tpm
create_dirs
setup_ssh_agent
setup_mirrors

log "Done!"
