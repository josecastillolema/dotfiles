# Ubuntu

Installs Sway alongside the existing Ubuntu desktop and deploys dotfiles.
Prefers Snap over Flatpak where available.

Requires the [box-images](../../README.md) repo cloned alongside this one
(`../box-images/distrobox/ubuntu/24.04/Containerfile`).

## Setup

```sh
sudo bash scripts/ubuntu/01-install-sway.sh   # reboot after this
bash scripts/ubuntu/02-deploy-dotfiles.sh      # builds distrobox image, deploys configs
```

See [sudo/pass setup](../../apply/sudo.sh) for the `sudo -A` configuration
(shared across distros). To reuse an existing pass store, import your GPG key
before running the deploy script:

```sh
# On the source machine:
gpg --export-secret-keys YOUR_EMAIL > ~/tmp/gpg-private.key
# Copy the key and ~/.password-store/ to the new machine, then:
gpg --import gpg-private.key
rm gpg-private.key
```
