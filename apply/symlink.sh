#!/bin/sh

# Create parent dirs, remove existing target dir if needed, then symlink.
link() { mkdir -p "$(dirname "$2")"; [ -d "$2" ] && rm -rf "$2"; ln -sf "$1" "$2"; }

# Config paths differ between Flatpak (Fedora) and Snap (Ubuntu)
if [ "${DISTRO:-}" = "ubuntu" ]; then
  CODE_CONFIG=~/.config/Code/User
  DISTROBOX_CONFIG=true
  HELIX_CONFIG=~/.config/helix
  NVIM_CONFIG=~/.config/nvim
  MPV_CONFIG=~/snap/mpv/current/.config/mpv
  TRANSMISSION_CONFIG=~/snap/transmission/current/.config/transmission
else
  CODE_CONFIG=~/.var/app/com.visualstudio.code/config/Code/User
  HELIX_CONFIG=~/.var/app/com.helix_editor.Helix/config
  NVIM_CONFIG=~/.var/app/io.neovim.nvim/config/nvim
  MPV_CONFIG=~/.var/app/io.mpv.Mpv/config/mpv
  TRANSMISSION_CONFIG=~/.var/app/com.transmissionbt.Transmission/config/transmission
fi

link $(pwd)/../autostart ~/.config/autostart
link $(pwd)/../bash/bash_logout ~/.bash_logout
link $(pwd)/../bash/bashrc.d ~/.bashrc.d
link $(pwd)/../code/keybindings.json "$CODE_CONFIG/keybindings.json"
link $(pwd)/../code/settings.json "$CODE_CONFIG/settings.json"
link $(pwd)/../containers ~/.config/containers
link $(pwd)/../codex/config.toml ~/.codex/config.toml
link $(pwd)/../crc.json ~/.crc/crc.json
[ "${DISTROBOX_CONFIG:-}" = "true" ] && link $(pwd)/../distrobox/distroboxrc ~/.distroboxrc
link $(pwd)/../desktop ~/.local/share/applications
link $(pwd)/../dunst ~/.config/dunst
link $(pwd)/../environment.d ~/.config/environment.d
# Re-run after creating a new Firefox profile
for dir in ~/.mozilla/firefox/*.*/; do
	[ -d "$dir" ] || continue
	link $(pwd)/../firefox/user.js "$dir/user.js"
done
link $(pwd)/../flatpak/overrides ~/.local/share/flatpak/overrides
# WORKAROUND: remove once https://codeberg.org/dnkl/fcft/src/branch/colrv1 is merged
link $(pwd)/../fontconfig ~/.config/fontconfig
link $(pwd)/../icons/hicolor/256x256/apps/co.anysphere.cursor.png ~/.local/share/flatpak/exports/share/icons/hicolor/256x256/apps/co.anysphere.cursor.png
link $(pwd)/../foot ~/.config/foot
link $(pwd)/../ghostty ~/.config/ghostty
link $(pwd)/../gcalcli ~/.config/gcalcli
link $(pwd)/../gh/config.yml ~/.config/gh/config.yml
link $(pwd)/../git ~/.config/git
# TODO: uncomment when kubectl 1.38 ships (kuberc GA)
#link $(pwd)/../kube/kuberc ~/.kube/kuberc
link $(pwd)/../gnome/texteditor/keyfile ~/.var/app/org.gnome.TextEditor/config/glib-2.0/settings/keyfile
link $(pwd)/../mousepad/keyfile ~/.var/app/org.xfce.mousepad/config/glib-2.0/settings/keyfile
link $(pwd)/../gtk-3.0 ~/.config/gtk-3.0
mkdir -p "$HELIX_CONFIG"
link $(pwd)/../helix/config.toml "$HELIX_CONFIG/config.toml"
link $(pwd)/../helix/languages.toml "$HELIX_CONFIG/languages.toml"
link $(pwd)/../helix/themes "$HELIX_CONFIG/themes"
link $(pwd)/../imv ~/.config/imv
link $(pwd)/../mimeapps.list ~/.config/mimeapps.list
link $(pwd)/../mpv/mpv.conf "$MPV_CONFIG/mpv.conf"
link $(pwd)/../mpv/input.conf "$MPV_CONFIG/input.conf"
link $(pwd)/../rofi ~/.config/rofi
link $(pwd)/../starship.toml ~/.config/starship.toml
if [ "${DISTRO:-}" = "ubuntu" ]; then
  # Symlink sway contents individually so a VM-local config file can coexist
  mkdir -p ~/.config/sway
  link $(pwd)/../sway/config.d ~/.config/sway/config.d
  link $(pwd)/../sway/90-bar.conf ~/.config/sway/90-bar.conf
  link $(pwd)/../sway/scripts ~/.config/sway/scripts
else
  link $(pwd)/../sway ~/.config/sway
fi
link $(pwd)/../swaync ~/.config/swaync
link $(pwd)/../systemd/user/sway-session.target.wants ~/.config/systemd/user/sway-session.target.wants
# Copied instead of symlinked: SELinux blocks systemd_logind_t from reading user_home_t.
# Re-run this command after editing systemd/logind.conf.d/lid.conf.
# Skipped on Ubuntu (no SELinux, symlinks work fine).
if [ "${DISTRO:-}" != "ubuntu" ]; then
  sudo mkdir -p /etc/systemd/logind.conf.d
  sudo cp $(pwd)/../systemd/logind.conf.d/lid.conf /etc/systemd/logind.conf.d/lid.conf
  # Copied instead of symlinked: SELinux blocks tlp_t from reading user_home_t.
  # Re-run this command after editing tlp/01-custom.conf.
  sudo cp $(pwd)/../tlp/01-custom.conf /etc/tlp.d/01-custom.conf
else
  sudo mkdir -p /etc/systemd/logind.conf.d /etc/tlp.d
  sudo ln -sf $(pwd)/../systemd/logind.conf.d/lid.conf /etc/systemd/logind.conf.d/lid.conf
  sudo ln -sf $(pwd)/../tlp/01-custom.conf /etc/tlp.d/01-custom.conf
  # Ubuntu ships fd-find as 'fdfind'; system-wide symlink so distrobox-host-exec can find it
  command -v fdfind >/dev/null 2>&1 && ! command -v fd >/dev/null 2>&1 && sudo ln -sf "$(command -v fdfind)" /usr/local/bin/fd
fi
link $(pwd)/../wrappers/askpass ~/.local/bin/askpass
link $(pwd)/../wrappers/autofirma ~/.local/bin/autofirma
link $(pwd)/../tmux.conf ~/.config/tmux/tmux.conf
link $(pwd)/../transmission/settings.json "$TRANSMISSION_CONFIG/settings.json"
link $(pwd)/../vim/vimrc ~/.vimrc
link $(pwd)/../vim/vimrc "$NVIM_CONFIG/init.vim"
link $(pwd)/../vim/vim ~/.vim
link $(pwd)/../vim/vim/ftplugin "$NVIM_CONFIG/ftplugin"
link $(pwd)/../waybar ~/.config/waybar
link $(pwd)/../wezterm.lua ~/.config/wezterm/wezterm.lua
link $(pwd)/../wireplumber ~/.config/wireplumber
link $(pwd)/../xfce4/uca.xml ~/.config/Thunar/uca.xml
link $(pwd)/../xfce4/xfconf ~/.config/xfce4/xfconf
link $(pwd)/../zathura ~/.config/zathura
# Re-run after creating a new Zen profile
for dir in ~/.zen/*.*/; do
	[ -d "$dir" ] || continue
	link $(pwd)/../zen/user.js "$dir/user.js"
	link $(pwd)/../zen/chrome/utils "$dir/chrome/utils"
	link $(pwd)/../zen/chrome/JS/openInFirefox.uc.js "$dir/chrome/JS/openInFirefox.uc.js"
done
