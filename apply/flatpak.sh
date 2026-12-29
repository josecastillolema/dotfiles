#!/bin/sh

#org.freedesktop.appstream-glib to validate flatpak appstreams
flatpak remote-add --user --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

apps=(
   #app.eduroam.geteduroam
   app.zen_browser.zen
   com.dropbox.Client
   com.google.Chrome
   #com.rustdesk.RustDesk
   #com.hunterwittenborn.Celeste
   #io.github.seadve.Kooha
   #org.ferdium.Ferdium
   #org.flatpak.Builder
   #org.freedesktop.appstream-glib
   org.gnome.FileRoller
   #org.gnome.NautilusPreviewer
   org.pwmt.zathura
   #org.gnome.TextEditor
   org.xfce.mousepad
   #org.virt_manager.virt-manager
   #org.wezfurlong.wezterm
   #us.zoom.Zoom
)

flatpak install --user -y "${apps[@]}"
