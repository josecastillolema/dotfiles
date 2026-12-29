#!/bin/bash
#
# Sets up sudo -A with askpass backed by pass + GPG.
# Idempotent: skips steps already done.
#
# Requires: gpg, pass (available in toolbox/distrobox)

set -euo pipefail

BOLD='\033[1m'
RESET='\033[0m'
step() { printf "\n${BOLD}==> %s${RESET}\n" "$1"; }

if command -v toolbox >/dev/null 2>&1; then
  _box='toolbox run'
elif command -v distrobox >/dev/null 2>&1; then
  _box='distrobox enter --'
else
  echo "Error: neither toolbox nor distrobox found" >&2
  exit 1
fi

step "Configuring gpg-agent"
mkdir -p ~/.gnupg
chmod 700 ~/.gnupg
if ! grep -q 'allow-loopback-pinentry' ~/.gnupg/gpg-agent.conf 2>/dev/null; then
  echo 'allow-loopback-pinentry' >> ~/.gnupg/gpg-agent.conf
fi
gpgconf --kill gpg-agent 2>/dev/null || true

step "Checking GPG key"
if ! gpg --list-keys "$(whoami)" &>/dev/null; then
  echo ""
  echo "Generating a GPG key for the pass store."
  echo "You will be asked to set a passphrase. This passphrase protects"
  echo "your password store and will be prompted once per session."
  gpg --quick-gen-key "$(whoami)" default default never
fi

GPG_FPR=$(gpg --list-keys --with-colons "$(whoami)" 2>/dev/null | awk -F: '/^fpr:/{print $10; exit}')

step "Initializing pass store"
if [ ! -f ~/.password-store/.gpg-id ]; then
  $_box pass init "$GPG_FPR"
fi

if ! $_box pass show sudo &>/dev/null; then
  echo ""
  echo "Add your sudo (login) password to the pass store."
  $_box pass insert sudo
fi

step "Configuring sudoers"
if [ -f /etc/sudoers.d/"$(whoami)" ] && grep -q NOPASSWD /etc/sudoers.d/"$(whoami)" 2>/dev/null; then
  echo "$(whoami) ALL=(ALL) ALL" | sudo tee /etc/sudoers.d/"$(whoami)" > /dev/null
  echo "Removed NOPASSWD from sudoers."
fi
