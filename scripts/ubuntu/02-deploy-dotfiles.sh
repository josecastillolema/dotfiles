#!/bin/bash
#
# Dotfiles deployment for Ubuntu.
# Run from the dotfiles repo root.
#
# Usage: bash scripts/ubuntu/02-deploy-dotfiles.sh
#
# Designed to be idempotent: safe to re-run.

set -euo pipefail

BOLD='\033[1m'
RESET='\033[0m'

step() { printf "\n${BOLD}==> %s${RESET}\n" "$1"; }

REPO_ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
cd "$REPO_ROOT"

step "Installing prerequisites"
sudo apt install -y flatpak

step "Building and creating distrobox container"
docker build -t localhost/distrobox-ubuntu:24.04 -f "$REPO_ROOT/../box-images/distrobox/ubuntu/24.04/Containerfile" "$REPO_ROOT/../box-images/distrobox/ubuntu/24.04"
distrobox create --image localhost/distrobox-ubuntu:24.04 --name ubuntu-distrobox-24 2>/dev/null || true
distrobox enter -- echo "Distrobox ready"

step "Installing Snap apps"
bash apply/snap.sh

step "Installing Flatpak apps (snap-unavailable only)"
bash apply/flatpak.sh

step "Enabling bashrc.d sourcing"
if ! grep -q 'bashrc.d' ~/.bashrc; then
	cat >> ~/.bashrc << 'BASHRC'

# Source custom scripts from ~/.bashrc.d/
if [ -d ~/.bashrc.d ]; then
  for rc in ~/.bashrc.d/*.sh ~/.bashrc.d/*.bash; do
    [ -r "$rc" ] && . "$rc"
  done
  unset rc
fi
BASHRC
fi

step "Creating config symlinks"
cd "$REPO_ROOT/apply"
DISTRO=ubuntu bash symlink.sh
cd "$REPO_ROOT"

echo ""
echo "Open Firefox (snap run firefox) and sign into your account."
echo "Close Firefox when done."
read -p "Press Enter to continue..."

step "Symlinking Firefox user.js into new profile"
for dir in ~/snap/firefox/common/.mozilla/firefox/*.*/; do
	[ "$(basename "$dir")" = "*.*" ] && continue
	ln -sf "$REPO_ROOT/firefox/user.js" "$dir/user.js"
done

echo ""
echo "Open Zen Browser (flatpak run app.zen_browser.zen) and close it when done."
read -p "Press Enter to continue..."

step "Symlinking Zen user.js into new profile"
for dir in ~/.var/app/app.zen_browser.zen/config/zen/*.*/; do
	[ "$(basename "$dir")" = "*.*" ] && continue
	ln -sf "$REPO_ROOT/zen/user.js" "$dir/user.js"
done

step "Importing host CA certificates into browser profiles"
bash apply/ca-certs.sh

step "Applying local settings and installing CLI tools"
bash apply/local.sh

step "Installing Python tools via uv"
bash apply/uv.sh

step "Installing Node packages"
bash apply/node.sh

step "Installing Go tools"
bash apply/go.sh

step "Setting up sudo with askpass (GPG + pass)"
bash apply/sudo.sh

step "Creating VM sway config"
cat > ~/.config/sway/config << 'SWAYCONFIG'
# VM-local sway config (not in dotfiles).
# Uses Alt as $mod since Super is intercepted by the host.
set $mod Mod1
set $left h
set $down j
set $up k
set $right l
set $term foot
set $rofi_cmd rofi -terminal '$term'
set $menu $rofi_cmd -show combi -combi-modes drun#run -modes combi

floating_modifier $mod normal

include /etc/sway/config.d/*
include config.d/*
include 90-bar.conf
include ~/.config/sway-local.conf
SWAYCONFIG
echo 'output * bg /usr/share/backgrounds/sway/Sway_Wallpaper_Blue_1920x1080.png fill' > ~/.config/sway-local.conf

step "Done! Log out and back in for full effect."
