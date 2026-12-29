#!/bin/bash
#
# Installs Sway alongside the existing Ubuntu desktop.
# Keeps GDM as login manager; Sway appears as a session option.
#
# Usage: sudo bash scripts/ubuntu/01-install-sway.sh
#
# Designed to be idempotent: safe to re-run if interrupted.

set -euo pipefail

if [[ $EUID -ne 0 ]]; then
    echo "Error: must run as root (sudo)"
    exit 1
fi

BOLD='\033[1m'
RESET='\033[0m'

step() { printf "\n${BOLD}==> %s${RESET}\n" "$1"; }

# ── Phase 0: System update ────────────────────────────────────────

step "Updating system"
apt update
apt upgrade -y

# ── Phase 1: Install Sway and components ──────────────────────────

step "Installing Sway and Wayland components"
apt install -y \
    sway \
    swaybg \
    swayidle \
    swaylock \
    waybar \
    rofi \
    foot \
    thunar \
    imv \
    grim \
    grimshot \
    slurp \
    wl-clipboard \
    wtype \
    kanshi \
    brightnessctl \
    playerctl \
    pavucontrol \
    pulseaudio-utils \
    xdg-desktop-portal-wlr \
    xwayland

# ── Phase 2: Install supporting packages ──────────────────────────

step "Installing CLI tools and fonts"
apt install -y \
    bat \
    blueman \
    cliphist \
    curl \
    distrobox \
    docker.io \
    fd-find \
    fzf \
    gvfs-backends \
    default-jre \
    fonts-jetbrains-mono \
    imagemagick \
    jq \
    libvirt-daemon-system \
    lsd \
    net-tools \
    papirus-icon-theme \
    tlp \
    trash-cli

# ── Phase 3: Install SwayNotificationCenter ───────────────────────

step "Installing SwayNotificationCenter"
if ! command -v swaync &>/dev/null; then
    apt install -y sway-notification-center 2>/dev/null || {
        echo "sway-notification-center not in repos, skipping (install manually or via PPA)"
    }
fi

# ── Phase 4: Enable TLP ──────────────────────────────────────────

step "Enabling TLP and Docker"
systemctl enable --now tlp 2>/dev/null || true
systemctl enable --now docker 2>/dev/null || true
usermod -aG docker "$SUDO_USER" 2>/dev/null || true

# ── Phase 5: NVIDIA compute (uncomment if not preinstalled) ──────
# Intel iGPU drives the display; NVIDIA stays available for compute
# (CUDA, kind + GPU Operator, etc.) with no sway-specific config needed.

#step "Installing NVIDIA driver and container toolkit"
#apt install -y nvidia-driver ubuntu-drivers-common
#ubuntu-drivers install
#cat > /etc/modprobe.d/nvidia.conf << 'EOF'
#options nvidia-drm modeset=1
#EOF
#
#curl -fsSL https://nvidia.github.io/libnvidia-container/gpgkey \
#  | gpg --dearmor -o /usr/share/keyrings/nvidia-container-toolkit-keyring.gpg
#curl -fsSL https://nvidia.github.io/libnvidia-container/stable/deb/nvidia-container-toolkit.list \
#  | sed 's#deb https://#deb [signed-by=/usr/share/keyrings/nvidia-container-toolkit-keyring.gpg] https://#' \
#  > /etc/apt/sources.list.d/nvidia-container-toolkit.list
#apt update
#apt install -y nvidia-container-toolkit
#nvidia-ctk runtime configure --runtime=docker
#systemctl restart docker

# ── Phase 6: Verify Sway session ─────────────────────────────────

step "Verifying Sway session file for GDM"
ls /usr/share/wayland-sessions/sway.desktop 2>/dev/null \
    && echo "Sway session available in GDM" \
    || echo "WARNING: sway.desktop not found in wayland-sessions"

# ── Phase 7: Clean up ────────────────────────────────────────────

step "Cleaning up"
apt autoremove -y
apt clean

step "Done! Reboot and select 'Sway' from the GDM session menu."
echo "Then run: bash scripts/ubuntu/02-deploy-dotfiles.sh"
