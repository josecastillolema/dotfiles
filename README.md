# dotfiles

My Linux desktop setup on [Fedora Sway Atomic](https://fedoraproject.org/atomic-desktops/sway/) and [Ubuntu](https://ubuntu.com/) with Sway.

![](https://raw.githubusercontent.com/josecastillolema/dotfiles/master/img/screenshot.png)

## Desktop

 - Window manager: **Sway** via baseOS

   Setup described [here](sway/README.md).

   Only use wayland applications; xwayland apps are not properly scaled [swaywm/sway#2966](https://github.com/swaywm/sway/issues/2966), drag and drop does not work [swaywm/sway#6460](https://github.com/swaywm/sway/issues/6460) and have a glitched behaviour uppon minimized on system tray [swaywm/sway#6905](https://github.com/swaywm/sway/issues/6905).

   All flatpak applications installed in user mode.

 - Notification daemon: `SwayNotificationCenter` via rpm-ostree / apt

  - Terminal:

      | Terminal              | Startup Time | CPU (idle) | Memory (RSS) |
      | --------------------- | ------------ | ---------- | ------------ |
      | **foot**              | 19 ms        | 1.4%       | 22.7 MB      |
      | **ghostty**           | 770 ms       | 0.1%       | 105.8 MB     |
      | **wezterm** (flatpak) | 193 ms       | 4.7%       | 107.2 MB     |

     - Primary: **Foot** via baseOS

       Amazingly fast. Miss a couple of features, namely a grabbable scrollbar and ligatures support [dnkl/foot#57](https://codeberg.org/dnkl/foot/issues/57).



     - Secondary: [**WezTerm**](https://wezfurlong.org/wezterm/) via [Flatpak](https://flathub.org/apps/org.wezfurlong.wezterm)

     - Tertiary: Ghostty 👻

  - IDE:
     - Primary: **Visual Studio Code** via [Flatpak](https://flathub.org/apps/com.visualstudio.code)

       With [JetBrains Mono font](https://github.com/JetBrains/JetBrainsMono) with programming ligatures installed via rpm-ostree.

       Instead of using SDK extensions [tend to opt for local language installs (golang, ocaml, etc.)](https://josecastillolema.github.io/dev-inmutable-distros/).

       Setup described [here](code/README.md).

     - Secundary: **Neovim** via [Flatpak](https://flathub.org/es/apps/io.neovim.nvim)

       Setup described [here](vim/README.md).

     - Tertiary: Giving **Helix** via [Flatpak](https://flathub.org/apps/com.helix_editor.Helix) a chance.

       Setup described [here](helix/README.md). Missing at least CodeLens and REPL support.

 - Browser
     - Primary: **Firefox** via [Flatpak](https://flathub.org/apps/org.mozilla.firefox) (Fedora) / [Snap](https://snapcraft.io/firefox) (Ubuntu)
     - Secondary: **Chrome** via [Flatpak](https://flathub.org/apps/com.google.Chrome)

       With flags `--ozone-platform-hint=wayland` and `--enable-pixel-canvas-recording=enabled`.

 - Messaging application: **Zen** via [Flatpak](https://flathub.org/apps/app.zen_browser.zen)

   Use it as client for GTranslate, GKeep, GCalendar, Gmail, Outlook, Teams, Slack, Google Chat, WhatsApp, Discord, Element, Feedly, ChatGPT and Gemini.

   Setup described [here](zen/README.md).

   Was using **Ferdium** via [Flatpak](https://flathub.org/apps/org.ferdium.Ferdium).

 - File manager: **Thunar** (via baseOS / apt) with the **Papirus icon theme** (via rpm-ostree / apt)

   Would prefer Nautilus if it were available via Flatpak [GNOME/nautilus#946](https://gitlab.gnome.org/GNOME/nautilus/-/issues/946) (with NautilusPreviewer (GNOME Sushi) via Flatpak (org.gnome.NautilusPreviewer) as well). Would consider PCMan FM but miss the preview feature.

 - Text editor: **Mousepad** via [Flatpak](https://flathub.org/en/apps/org.xfce.mousepad)

 - Images
    - Viewer: `imv` via baseOS
    - Basic photo editing: **Drawing** via [Flatpak](https://flathub.org/apps/com.github.maoschanz.drawing)

 - PDF
    - Reader: Zathura via [Flatpak](https://flathub.org/es/apps/org.pwmt.zathura)
    - Editing
      - Basic editing via **Evince** (GNOME Document Viewer) via [Flatpak](https://flathub.org/apps/org.gnome.Evince) and Firefox
      - **Xournal++** via [Flatpak](https://flathub.org/apps/com.github.xournalpp.xournalpp) for adding images, etc.
      - **PDF Arranger** via [Flatpak](https://flathub.org/apps/com.github.jeromerobert.pdfarranger) for merging PDF files.

 - Video player: **mpv** via [Flatpak](https://flathub.org/apps/io.mpv.Mpv)

 - Torrent client: **Transmission** via [Flatpak](https://flathub.org/apps/com.transmissionbt.Transmission)

 - File sync
     - **Dropbox** via [Flatpak](https://flathub.org/apps/com.dropbox.Client)
     - Don't have a good alternative for Gdrive at the moment. **Celeste** via [Flatpak](https://flathub.org/apps/com.hunterwittenborn.Celeste) was discontinued and `rclone` it's not ideal for my use case.

 - Office suite: **LibreOffice** via [Flatpak](https://flathub.org/apps/org.libreoffice.LibreOffice)

 - Display setup
     - `wdisplays` via toolbx / distrobox
     - `wl-mirror` via toolbx / distrobox

 - Screen recording: `wf-recorder` via toolbx / distrobox. May consider `wl-screenrec` (with GPU support) in the future.

## Tools

 - Shell: `bash` via baseOS
 - Prompt: `starship` via local install
 - Text editor: `neovim` via [Flatpak](https://flathub.org/es/apps/io.neovim.nvim)
 - Application management: `rpm-ostree` and `flatpak` (Fedora) / `apt`, `snap` and `flatpak` (Ubuntu)
 - Terminal multiplexer: `tmux` in remote systems
 - Configuration management: `ansible` via [toolbx](https://github.com/josecastillolema/toolbox-images/blob/main/fedora-toolbox-38/Containerfile#L16)
 - Containers: `podman` and `toolbox` (Fedora) / `docker` and `distrobox` (Ubuntu) via base OS
   - [Toolbx images](https://github.com/josecastillolema/toolbox-images) / [Distrobox images](box-images/distrobox/)
 - Keyboard input: `wtype` via rpm-ostree / apt
 - Password management: `pass` via toolbx / distrobox with `sudo -A` integration (see [`apply/sudo.sh`](apply/sudo.sh))
 - Power management: `tlp` via rpm-ostree / apt.
 Tried out `tuned-ppd` but it needs an external controller (i.e.: gnome-settings-daemon), see [redhat-performance/tuned#708](https://github.com/redhat-performance/tuned/issues/708), or manually creating a [user systemd controller service](https://github.com/josecastillolema/dotfiles/tree/main/systemd).
 - Virtualization: [`kcli`](https://kcli.readthedocs.io/en/latest/) via [toolbx](https://github.com/josecastillolema/toolbox-images/blob/main/fedora-toolbox-38/Containerfile#L19-L21)
   - [Kcli plans](https://github.com/josecastillolema/kcli-plans)
 - Kubernetes: `kind` and `kube-burner` via local install

## Tricks

 - For [ovn-kubernetes](https://github.com/ovn-org/ovn-kubernetes/):

    ```
    $ sudo modprobe openvswitch
    ```

 - For [KubeVirt](https://kubevirt.io/):
   - Create the kind cluster as root
   - The following command will allow the installation of KubeVirt in a rootless cluster but then the VMs won't be created because rootless podman is unable to create pods in kind with ephemeral storage requests [kubernetes-sigs/kind#3359](https://github.com/kubernetes-sigs/kind/issues/3359):

      ```
      $ sudo chown $USER /dev/kvm
      ```

 - For running kind clusters locally:

    ```
    $ sudo sysctl -w kernel.keys.maxkeys=5000
    ```

 - Create a kind cluster using rootless podman as provider without the need of setting systemd property `Delegate=yes` (see [https://kind.sigs.k8s.io/docs/user/rootless/](https://kind.sigs.k8s.io/docs/user/rootless/)):

    ```
    KIND_EXPERIMENTAL_PROVIDER=podman systemd-run --scope --user ~/go/bin/kind create cluster
    ```
 - Add kernel boot parameters:

    ```
    rpm-ostree kargs --editor          # Fedora Atomic
    sudo nano /etc/default/grub        # Ubuntu (then sudo update-grub)
    ```

## Issues

If you have managed to get working any of the following please let me know:
 - Claude Code
   - Add delete functionality in /resume session selector [anthropics/claude-code#18502](https://github.com/anthropics/claude-code/issues/18502)
   - Setting to enforce full/streamed Bash output visibility [anthropics/claude-code#80491](https://github.com/anthropics/claude-code/issues/80491)
 - CRC
   - [RFE] CRC libvirt related resources should be in the user namespace, not root [crc-org/crc#3541](https://github.com/crc-org/crc/issues/3541)
 - Dropbox
   - <s>Tray icon not working [flathub/com.dropbox.Client#265](https://github.com/flathub/com.dropbox.Client/issues/265)</s>
   - Tray icon missing after switch to libappindicator [flathub/com.dropbox.Client#370](https://github.com/flathub/com.dropbox.Client/issues/370). Workaround: rolled back to 273.4.4708 and masked with `flatpak mask --user com.dropbox.Client` <!-- TODO: unmask once #370 is fixed -->
 - Emacs
   - ^G detaches text-mode emacs from terminal [flathub/org.gnu.emacs#6](https://github.com/flathub/org.gnu.emacs/issues/6)
   - Pure-GTK (wayland) support [flathub/org.gnu.emacs#58](https://github.com/flathub/org.gnu.emacs/issues/58)
 - Flatpak
   - Firefox/Zen Flatpaks don't trust host CA certificates (e.g. corporate/enterprise CAs). The p11-kit client-server plumbing works (`trust list` inside the sandbox shows host CAs), but Firefox's NSS doesn't use it for TLS verification [flatpak/flatpak#2721](https://github.com/flatpak/flatpak/issues/2721), [Mozilla Bug 1762854](https://bugzilla.mozilla.org/show_bug.cgi?id=1762854), [zen-browser/desktop#7202](https://github.com/zen-browser/desktop/issues/7202). Workaround: import the CA cert into each browser profile with `certutil -A -d sql:<profile> -n "<CA name>" -t "CT,C,C" -i <cert.pem>`
   - <s>flatpak-spawn --host doesn't work with apps requiring tty/pty [flatpak/flatpak-xdg-utils#57](https://github.com/flatpak/flatpak-xdg-utils/issues/57)</s>
   - [Feature request]: Support applications with internal sandboxes [flatpak/flatpak#5921](https://github.com/flatpak/flatpak/issues/5921)
 - Ferdium
   - <s>Allow setting default zoom level per service [ferdium/ferdium-app#1556](https://github.com/ferdium/ferdium-app/issues/1556)</s>
   - Credentials autocomplete [ferdium/ferdium-app#1425](https://github.com/ferdium/ferdium-app/issues/1425)
   - Feature: Ability to add Chrome extensions like password managers [ferdium/ferdium-app#135](https://github.com/ferdium/ferdium-app/issues/135)
   - <s>Unable to print from Gmail view [ferdium/ferdium-app#1573](https://github.com/ferdium/ferdium-app/issues/1573)</s>
   - <s>Stuck in purple screen in Linux with Wayland [ferdium/ferdium-app#1551](https://github.com/ferdium/ferdium-app/issues/1551)</s>
   - <s>Zoom resets after service change [ferdium/ferdium-app#1419](https://github.com/ferdium/ferdium-app/issues/1419)</s>
 - Firefox
   - Slack huddles are not available [webcompat/web-bugs#82623](https://github.com/webcompat/web-bugs/issues/82623)
   - <s>Prime Video does not work (neither Chrome nor Firefox) https://www.primevideo.com/region/na/help?nodeId=GU85HKX66NVFNQ9Y</s>
 - Foot
   - COLRv1 color emoji not rendered — fcft [does not support COLRv1](https://codeberg.org/dnkl/fcft) (Fedora 43+ ships only `Noto-COLRv1.ttf`). WIP support in fcft [`colrv1` branch](https://codeberg.org/dnkl/fcft/src/branch/colrv1)
 - Ghostty
   - Further ways to reduce startup time? [ghostty-org/ghostty#8475](https://github.com/ghostty-org/ghostty/discussions/8475)
   - Middle-click paste from primary selection does not work on Hyprland/Wayland [ghostty-org/ghostty#12181](https://github.com/ghostty-org/ghostty/discussions/12181)
   - Packaging Ghostty for Flatpak/Flathub [ghostty-org/ghostty#3201](https://github.com/ghostty-org/ghostty/discussions/3201)
 - GNOME
   - gvfsd-recent preventing system suspension [GNOME/gvfs#715](https://gitlab.gnome.org/GNOME/gvfs/-/issues/715)
 - Helix
   - feat(lsp): code lenses [helix-editor/helix#5063](https://github.com/helix-editor/helix/pull/5063)
 - Kind
   - <s>Unable to create pods in rootless mode with ephemeral storage requests [kubernetes-sigs/kind#3359](https://github.com/kubernetes-sigs/kind/issues/3359)</s>
 - Nautilus
   - Extract files to current folder [r/gnome/112a3jq](https://www.reddit.com/r/gnome/comments/112a3jq/extract_files_to_current_folder/)
   - Nautilus on Flathub [GNOME/nautilus#946](https://gitlab.gnome.org/GNOME/nautilus/-/issues/946)
 - NeoVim
   - <s>[NeoVim lsp] Unable to find root directory [ocaml/ocaml-lsp#1050](https://github.com/ocaml/ocaml-lsp/issues/1050)</s>
 - Papirus icon theme
   - Blueman-applet tray icon no longer differentiates between bluetooth enabled and bluetooth connected [PapirusDevelopmentTeam/papirus-icon-theme#4077](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme/issues/4077)
 - Starship
   - Conditional styling for Toolbx symbol [starship/starship#2724](https://github.com/starship/starship/issues/2724)
 - Sway
   - Allow all glob patterns in output configs [swaywm/sway#5629](https://github.com/swaywm/sway/pull/5629)
   - <s>Drag & Drop from XWayland apps to Wayland ones: it only works occasionally [swaywm/sway#6460](https://github.com/swaywm/sway/issues/6460)</s>
   - <s>Differentiate between *app_ids* that start the same [swaywm/sway#7838](https://github.com/swaywm/sway/issues/7838)</s>
   - Fast scroll using *$mod + ScrollWheel*. Tried with:
      ```
      bindsym --whole-window $mod+button4 exec "wtype -M shift -k Prior"
      bindsym --whole-window $mod+button5 exec "wtype -M shift -k Next"
      ```
       - Problem 1: Only works the first wheel turn, then need to relase and press again *$mod*
       - Problem 2: Different apps use different combinations, i.e.: just *ScrollWheel* or *Shift+ScrollWheel*
   - Persistent workspaces [swaywm/sway#7631](https://github.com/swaywm/sway/pull/7631)
   - <s>Share a specific window on Google Meet [swaywm/sway#3282](https://github.com/swaywm/sway/issues/3282)</s>
   - <s>XWayland windows gets tiled uppong being reopened from system tray [swaywm/sway#6905](https://github.com/swaywm/sway/issues/6905)</s>
 - Toolbx
   - <s>Is there a way to preserve toolbox PWD upon exit? [containers/toolbox#1604](https://github.com/containers/toolbox/issues/1604)</s>
   - <s>Load completions from the host [containers/toolbox#1302](https://github.com/containers/toolbox/issues/1472)</s>
   - Support for custom commands upon entering container [containers/toolbox#1302](https://github.com/containers/toolbox/issues/1302)
   - Optionally make exec session terminate with parent [containers/toolbox#1204](https://github.com/containers/toolbox/issues/1204)
   - podman run/exec should not ignore the SIGHUP signal [containers/toolbox#1400](https://github.com/containers/toolbox/issues/1400)
 - Transmission
   - Support running in the background on Linux [transmission/transmission#5484](https://github.com/transmission/transmission/issues/5484)
 - Vim Flatpak
   - Wayland support [vim/vim#4727](https://github.com/vim/vim/issues/4727), [vim/vim#9639](https://github.com/vim/vim/pull/9639)
 - Visual Studio Code
   - <s>Add optional Wayland support [flathub/com.visualstudio.code#471](https://github.com/flathub/com.visualstudio.code/issues/471)</s>
   - <s>Crash when rebuilding application menu on wayland [microsoft/vscode#184124](https://github.com/microsoft/vscode/issues/184124)</s>
   - Exit Vim Insert Mode on Save [VSCodeVim/Vim#2411](https://github.com/VSCodeVim/Vim/issues/2411)
   - <s>JetBrains Mono font ligatures not working [JetBrains/JetBrainsMono#655](https://github.com/JetBrains/JetBrainsMono/issues/655)</s>
   - Paste through mouse middle button does not insert text at cursor position [VSCodeVim/Vim#5065](https://github.com/VSCodeVim/Vim/issues/5065)
   - Reset to normal mode when leaving file focus [VSCodeVim/Vim#7553](https://github.com/VSCodeVim/Vim/issues/7553)
   - <s>Small/giant mouse cursor [microsoft/vscode#136390](https://github.com/microsoft/vscode/issues/136390)</s>
 - Watch (procps-ng)
   - `watch` does not handle terminal resize correctly, output stays wrapped/garbled at the old size until the command is restarted [procps-ng/procps#417](https://gitlab.com/procps-ng/procps/-/issues/417)
 - Wezterm
   - Fix crash on hidpi with wayland [wezterm/wezterm#6508](https://github.com/wezterm/wezterm/pull/6508): this is preventing `front_end="WebGpu"` to work on fractional scaled monitors
   - Wezterm sometimes including ending ")" with url [wezterm/wezterm#7454](https://github.com/wezterm/wezterm/issues/7454)
 - Zathura
   - <s>Publish on Flathub? [pwmt/zathura#655](https://github.com/pwmt/zathura/issues/655)</s>

## Setup

| Target | Setup guide |
| ------ | ----------- |
| Fedora Sway (from Workstation) | [`scripts/fedora-sway/`](scripts/fedora-sway/README.md) |
| Ubuntu with Sway | [`scripts/ubuntu/`](scripts/ubuntu/README.md) |

## Dell Pro Max 16 Premium

 - **GPU**: NVIDIA RTX PRO 3000 Blackwell 12GB GDDR7 (compute only; Intel iGPU drives the display)

   The Intel integrated GPU drives Sway/Wayland (no NVIDIA-specific wlroots workarounds needed). The NVIDIA dGPU is reserved for compute workloads (CUDA, kind + GPU Operator testing) via the NVIDIA Container Toolkit.

## Lenovo ThinkPad P1 Gen 4i

 - **GPU**: Intel TigerLake-H UHD Graphics (`9a60`).

   - **Atomic (rpm-ostree)**: forced the newer `xe` driver instead of `i915` via kernel args (see [`apply/rpm-ostree.sh`](apply/rpm-ostree.sh)):

      ```
      rpm-ostree kargs --append="i915.force_probe=!9a60" --append="xe.force_probe=9a60"
      ```

   - **Workstation (dnf)**: staying on `i915` with GuC/SLPC enabled for better GPU power management. GuC offloads frequency scaling to firmware (SLPC) and enables Render C-states (RC), reducing power at idle and light loads. Set via kernel args (see [`scripts/workstation-to-sway.sh`](scripts/workstation-to-sway.sh)):

      ```
      grubby --update-kernel=ALL --args="i915.enable_guc=3"
      ```

      Verify after reboot: `sudo dmesg | grep -iE 'guc|slpc'` should show "SLPC enabled".

 - **Btrfs compression**: With composefs (Fedora 42+), root mount options from `/etc/fstab` are ignored, disabling `compress=zstd:1`. Workaround: move compression to kernel args and comment the `/` entry in `/etc/fstab` ([atomic-desktops/tracker#72](https://forge.fedoraproject.org/atomic-desktops/tracker/issues/72)):

    ```
    rpm-ostree kargs --delete=rootflags=subvol=root --append=rootflags=subvol=root,compress=zstd:1
    ```

 - **Suspend**: Set BIOS sleep state to S3 (deep) for better battery life during suspend. In BIOS: **Config → Power → Sleep State → Linux**. Verify with:

    ```
    $ cat /sys/power/mem_sleep
    s2idle [deep]
    ```

 - **Audio**: Tiger Lake speaker profile configured in [`wireplumber/wireplumber.conf.d/50-tiger-lake-speaker-profile.conf`](wireplumber/wireplumber.conf.d/50-tiger-lake-speaker-profile.conf)

 - **Backlight**: Using `intel_backlight` device for brightness control (see [`swaync/config.json`](swaync/config.json))

## TODO
 - Setup hibernation
    - [https://discussion.fedoraproject.org/t/setup-hibernation-on-silverblue-kionite/78834](https://discussion.fedoraproject.org/t/setup-hibernation-on-silverblue-kionite/78834)
    - [https://bbs.archlinux.org/viewtopic.php?id=259382](https://bbs.archlinux.org/viewtopic.php?id=259382)
