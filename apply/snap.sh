#!/bin/sh

classic=(
   code
   helix
   nvim
)

apps=(
   drawing
   evince
   firefox
   gnome-boxes
   jdownloader2
   libreoffice
   mpv
   pdfarranger
   transmission
   xournalpp
)

for snap in "${classic[@]}"; do
  sudo snap install "$snap" --classic
done

sudo snap install "${apps[@]}"
