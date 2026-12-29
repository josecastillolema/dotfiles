#!/bin/sh
# Runs a command on the host from inside a container.
# Falls back to running directly if not in a container.
if command -v flatpak-spawn >/dev/null 2>&1; then
  exec flatpak-spawn --host "$@"
elif command -v distrobox-host-exec >/dev/null 2>&1; then
  exec distrobox-host-exec "$@"
else
  exec "$@"
fi
