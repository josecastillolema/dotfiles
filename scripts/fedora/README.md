# Fedora Sway

Converts a Fedora Workstation (GNOME) into a Sway desktop.

```sh
sudo bash scripts/fedora-sway/01-install-sway.sh   # reboot after this
bash scripts/fedora-sway/02-deploy-dotfiles.sh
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
