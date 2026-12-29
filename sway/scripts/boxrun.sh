#!/bin/sh
# Runs a command via toolbox or distrobox, falling back to native if neither exists.
# Use --native to prefer native execution when the command is locally available.
native=false
if [ "$1" = "--native" ]; then
  native=true; shift
fi
cmd="$1"; shift
if [ "$native" = true ] && command -v "$cmd" >/dev/null 2>&1; then
  exec "$cmd" "$@"
elif command -v toolbox >/dev/null 2>&1; then
  exec toolbox run "$cmd" "$@"
elif command -v distrobox >/dev/null 2>&1; then
  exec distrobox enter -- "$cmd" "$@"
else
  exec "$cmd" "$@"
fi
