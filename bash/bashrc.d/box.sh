if [ -f /run/.toolboxenv ] || [ ! -z $FLATPAK_ID ]; then
   if [ -f /run/.toolboxenv ]; then
      if [ -f /run/.containerenv ] && [ -s /run/.containerenv ]; then
        source /run/.containerenv
      elif [ -n "${CONTAINER_ID:-}" ]; then
        name="$CONTAINER_ID"
      fi
      [[ -t 1 ]] && printf "\033]777;container;pop;;\033\\"
      builtin cd ${PWD#/var}
      export PATH="$PATH:~/.local/bin/toolbox"
      shopt -s huponexit
   fi
   if [ ! -z $FLATPAK_ID ]; then
      #alias opam='flatpak-spawn --host $HOME/bin/opam'
      alias toolbox='flatpak-spawn --host toolbox'
   fi

   # Host execution: flatpak-spawn (toolbox) or distrobox-host-exec (distrobox)
   if command -v flatpak-spawn >/dev/null 2>&1; then
      _host_exec='flatpak-spawn --host'
   elif command -v distrobox-host-exec >/dev/null 2>&1; then
      _host_exec='distrobox-host-exec'
   fi

   if [ -n "${_host_exec:-}" ]; then
      alias flatpak="$_host_exec flatpak"
      alias locate="$_host_exec locate"
      alias open="$_host_exec xdg-open"
      alias updatedb="$_host_exec updatedb"

      # Use host-exec for tools only when not available locally.
      # type -P checks PATH only, ignoring aliases set by earlier scripts.
      if ! type -P lsd >/dev/null 2>&1; then
         alias ls="$_host_exec lsd --icon always"
         alias lsd="$_host_exec lsd --icon always"
      fi
      if ! type -P bat >/dev/null 2>&1 && ! type -P batcat >/dev/null 2>&1; then
         alias cat="$_host_exec bat -p -P"
      fi
      if ! type -P fd >/dev/null 2>&1; then
         alias fd="$_host_exec fd"
         export FZF_DEFAULT_COMMAND="$_host_exec fd --type f"
      fi
      if ! type -P nvim >/dev/null 2>&1 && ! type -P io.neovim.nvim >/dev/null 2>&1; then
         alias vi="$_host_exec nvim"
         alias vim="$_host_exec nvim"
         alias v="$_host_exec nvim"
      fi
      if ! type -P code >/dev/null 2>&1 && ! type -P com.visualstudio.code >/dev/null 2>&1; then
         alias code="$_host_exec code"
      fi
      if ! type -P hx >/dev/null 2>&1 && ! type -P com.helix_editor.Helix >/dev/null 2>&1; then
         alias hx="$_host_exec hx"
      fi

      #alias jq="$_host_exec jq"   # need the real one for kind.sh
      alias rm=trash
      alias rm2=/usr/bin/rm

      # Toolbox-specific: Flatpak apps and podman-remote
      if [[ "$_host_exec" == "flatpak-spawn --host" ]]; then
         export CONTAINER_ENGINE=podman-remote
         export RAMALAMA_CONTAINER_ENGINE=podman-remote
         alias code="$_host_exec flatpak run com.visualstudio.code"
         #alias emacs="$_host_exec flatpak run org.gnu.emacs"
         alias hx="$_host_exec flatpak run com.helix_editor.Helix"
         alias podman='podman-remote'
         alias vi="$_host_exec flatpak --env=TERM=xterm-256color run io.neovim.nvim"
         alias vim=vi
         alias v=vi
      fi

      # Lazy-load completions for host commands
      _host_load_completion() {
          local alias_name=$1 host_cmd=$2
          complete -r "$alias_name" 2>/dev/null

          local comp
          comp=$($_host_exec bash -c "${host_cmd} completion bash 2>/dev/null")
          [[ -z "$comp" ]] && comp=$($_host_exec cat "/usr/share/bash-completion/completions/${host_cmd}" 2>/dev/null)
          [[ -z "$comp" ]] && return

          if [[ "$comp" =~ complete\ -C\ [^\ ]+\ ([a-zA-Z0-9_-]+) ]]; then
              local completer
              completer=$(sed -n "s/^complete -C \([^ ]*\) .*/\1/p" <<< "$comp")
              eval "_host_completer_${alias_name//-/_}() {
                  COMPREPLY=(\$(COMP_LINE=\"\$COMP_LINE\" COMP_POINT=\"\$COMP_POINT\" $_host_exec ${completer} 2>/dev/null))
              }"
              complete -F "_host_completer_${alias_name//-/_}" "$alias_name"
              return 124
          fi

          eval "$comp"

          if [[ "$alias_name" != "$host_cmd" ]]; then
              local reg
              reg=$(complete -p "$host_cmd" 2>/dev/null) && {
                  complete -r "$host_cmd" 2>/dev/null
                  eval "${reg% *} $alias_name"
              }
          fi
          return 124
      }

      _host_register_completions() {
          local alias_name host_cmd func
          while read -r alias_name host_cmd; do
              [[ "$host_cmd" == "flatpak" && "$alias_name" != "flatpak" ]] && continue
              [[ $(complete -p "$alias_name" 2>/dev/null) == *_fzf_* ]] && continue
              func="_host_comp_${alias_name//-/_}"
              eval "${func}() { _host_load_completion '${alias_name}' '${host_cmd}'; }"
              complete -F "$func" "$alias_name"
          done < <(alias -p | sed -n "s/^alias \([a-zA-Z0-9_-]*\)='${_host_exec} \([a-zA-Z0-9_.-]*\).*/\1 \2/p")
      }
      _host_register_completions
      unset -f _host_register_completions
   fi

   if [[ ${name:-} = "flutter" ]]; then
      export CHROME_EXECUTABLE=/usr/bin/chromium-browser
   fi
   if [[ ${name:-} = "ocaml" ]] || [[ ${name:-} = "mirage" ]] || [[ ${name:-} = "ocaml-min" ]]; then
      eval $(opam env --root /opt/opam --set-root)
      if [ ! -O /opt/opam ]; then
         sudo chown -R jose:jose /opt/opam/
         opam var --switch ${OPAM_SWITCH_PREFIX##*/} user=$USER
         opam var --switch ${OPAM_SWITCH_PREFIX##*/} group=$USER
      fi
      unalias code
   fi
   if [[ ${name:-} = "ocaml-bin" ]]; then
      PATH=$(echo "$PATH" | sed -e 's/\/var\/home\/jose\/.opam\/default\/bin://')
      PATH=$(echo "$PATH" | sed -e 's/\/var\/home\/jose\/.opam\/4.14.1\/bin://')
      PATH=$(echo "$PATH" | sed -e 's/\/home\/jose\/.local\/bin://')
      unalias code
      unset CAML_LD_LIBRARY_PATH
      unset OCAML_TOPLEVEL_PATH
      unset OPAM_SWITCH_PREFIX
      unset MANPATH
      #export CAML_LD_LIBRARY_PATH=/usr/local/lib/ocaml:/usr/local/lib/ocaml/stublibs:/usr/local/lib/ocaml/lib
   fi
fi
