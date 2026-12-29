alias ....='cd ../../..'
alias ...='cd ../../'
alias ..='cd ..'
alias -- -='cd -' # Causing problems with Claude
if command -v bat >/dev/null 2>&1; then
  alias b=bat
  alias cat='bat -p -P --tabs 2'
elif command -v batcat >/dev/null 2>&1; then
  alias b=batcat
  alias bat=batcat
  alias cat='batcat -p -P --tabs 2'
fi
alias c=cat
alias cat2=/usr/bin/cat
alias cd--='cd --'
alias cd-='cd -'
alias cd..='cd ..'
alias cl=claude-enmaas
alias cld='claude-enmaas --dangerously-skip-permissions'
alias clr='claude-enmaas --resume'
#alias claude='http_proxy= https_proxy= claude'
alias clauded='claude-enmaas --dangerously-skip-permissions'
alias clauder='claude-enmaas --resume'
alias cn='cat -n'
if command -v com.google.Chrome >/dev/null 2>&1; then
  alias chrome='com.google.Chrome --ozone-platform=wayland'
fi
if command -v com.visualstudio.code >/dev/null 2>&1; then
  alias code=com.visualstudio.code
fi
alias cx=codex
alias cursor='~/.local/bin/Cursor.AppImage --ozone-platform-hint=auto --enable-features=UseOzonePlatform,WaylandWindowDecorations'
alias dc=cd
alias diff='diff --color'
#alias e='emacs -nw'
#alias emacs='org.gnu.emacs'
alias f=flatpak
alias fd='fd --no-ignore'
alias ferdium='flatpak run --socket=wayland --nosocket=x11 org.ferdium.Ferdium --enable-features=UseOzonePlatform,WaylandWindowDecorations --ozone-platform-hint=auto --disable-gpu-memory-buffer-video-frames'
alias g=grep
alias gi=grepi
alias gr=grepr
alias gri=grepri
#alias gvim='org.vim.Vim'
alias h=head
alias hn='head -n'
if command -v com.helix_editor.Helix >/dev/null 2>&1; then
  alias hx=com.helix_editor.Helix
fi
alias k=kubectl
alias kd='oc --kubeconfig ~/.kube/doca.kubeconfig'
alias kcli='podman run --net host -it --rm --security-opt label=disable -v $HOME/.ssh:/root/.ssh -v $HOME/.kcli:/root/.kcli -v /var/lib/libvirt/images:/var/lib/libvirt/images -v /var/run/libvirt:/var/run/libvirt -v $PWD:/workdir quay.io/karmab/kcli'
alias kclishell='podman run --net host -it --rm --security-opt label=disable -v $HOME/.ssh:/root/.ssh -v $HOME/.kcli:/root/.kcli -v /var/lib/libvirt/images:/var/lib/libvirt/images -v /var/run/libvirt:/var/run/libvirt -v $PWD:/workdir --entrypoint=/bin/bash quay.io/karmab/kcli'
alias kcliweb='podman run -p 9000:9000 --net host -it --rm --security-opt label=disable -v $HOME/.ssh:/root/.ssh -v $HOME/.kcli:/root/.kcli -v /var/lib/libvirt/images:/var/lib/libvirt/images -v /var/run/libvirt:/var/run/libvirt -v $PWD:/workdir --entrypoint=/usr/bin/kweb quay.io/karmab/kcli'
alias kind='KIND_EXPERIMENTAL_PROVIDER=podman kind'
if command -v lsd >/dev/null 2>&1; then
  alias ls='lsd --icon always'
fi
alias l=ls
alias la='ls -A'
alias ll='ls -lFh --git'
alias lla='ll -A'
alias lal='ll -A'
alias lt='ls -t'
alias lth='ls --color=always -t | head'
alias ls2='/usr/bin/ls --color=auto'
alias ll2='/usr/bin/ls -l --color=auto'
#alias ls='ls --color -B'
alias ntfy='curl https://ntfy.sh/aertop-761 -d'
alias o=open
alias open=xdg-open
alias p=podman
if command -v docker >/dev/null 2>&1; then
  alias d=docker
fi
alias rm2=/usr/bin/rm
alias sm="~/dev/release/hack/secret-manager.sh"
if command -v toolbox >/dev/null 2>&1; then
  alias t='toolbox enter'
elif command -v distrobox >/dev/null 2>&1; then
  alias t='distrobox enter'
fi
if command -v io.neovim.nvim >/dev/null 2>&1; then
  alias vi='io.neovim.nvim'
elif command -v nvim >/dev/null 2>&1; then
  alias vi='nvim'
fi
alias v=vi
alias vim=vi
alias uptime2='journalctl -b -t systemd-sleep -o short-unix --no-pager | grep "returned from sleep" | tail -1 | awk -v now="$(date +%s)" "{printf \"%dh %dm %ds\n\", (now-int(\$1))/3600, ((now-int(\$1))%3600)/60, (now-int(\$1))%60}"'
alias vi2=/usr/bin/vi
alias venv='python -m venv .'
alias watch='watch '
if [ ! -f /run/.toolboxenv ] && [ ! -f /run/.containerenv ]; then
  if command -v toolbox >/dev/null 2>&1; then
    _box='toolbox run'
    _box_host_exec='flatpak-spawn --host'
  elif command -v distrobox >/dev/null 2>&1; then
    _box='distrobox enter --'
    _box_host_exec='distrobox-host-exec'
  fi
  if [ -n "${_box:-}" ]; then
    alias aws="$_box aws"
    alias cliphist="$_box cliphist"
    alias gcloud="$_box gcloud"
    alias gh="$_box gh"
    alias helm="$_box helm"
    alias make="$_box make"
    alias pass="$_box pass"
    alias rm="$_box trash"
    alias shellcheck="$_box shellcheck -S warning"
    alias telnet="$_box telnet"
    alias tldr="$_box tldr"
    alias wdisplays="$_box wdisplays"
    alias wf-recorder="_wfr_geom=\$(slurp) && $_box wf-recorder -g \"\$_wfr_geom\""
    alias wl-mirror="$_box wl-mirror"
  fi
  if command -v toolbox >/dev/null 2>&1; then
    alias dnf='toolbox run dnf'
  fi
  unset _box _box_host_exec
else
  alias wf-recorder='wf-recorder -g "$(if command -v flatpak-spawn >/dev/null 2>&1; then flatpak-spawn --host slurp; elif command -v distrobox-host-exec >/dev/null 2>&1; then distrobox-host-exec slurp; fi)"'
fi
