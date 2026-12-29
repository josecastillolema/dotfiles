# Reload git completion (fzf overrides it with _fzf_path_completion)
_comp_load git 2>/dev/null

if command -v kubectl >/dev/null 2>&1; then
  source <(kubectl completion bash)
  complete -o default -F __start_kubectl k
fi

if command -v oc >/dev/null 2>&1; then
  source <(oc completion bash)
fi

if command -v flatpak >/dev/null 2>&1; then
  source /usr/share/bash-completion/completions/flatpak 2>/dev/null
  complete -o nospace -F __flatpak f
fi

if command -v podman >/dev/null 2>&1; then
  source /usr/share/bash-completion/completions/podman 2>/dev/null
  complete -o default -F __start_podman p
fi

if command -v docker >/dev/null 2>&1; then
  source /usr/share/bash-completion/completions/docker 2>/dev/null
  complete -o default -F _docker d
fi

#if [ ! -f /run/.toolboxenv ]; then
#  . /usr/share/bash-completion/completions/podman
#  complete -o default -F __start_podman p
#fi

#export CARAPACE_BRIDGES='zsh,fish,bash,inshellisense' # optional
#source <(carapace _carapace)

# Lazy-load completions for commands aliased to run inside a container.
# On first TAB, fetches the real completion from inside the container,
# evals it (cached in-memory for the session), then retries.
if [ ! -f /run/.toolboxenv ] && [ ! -f /run/.containerenv ]; then
    if command -v toolbox >/dev/null 2>&1; then
      _box_run='toolbox run'
    elif command -v distrobox >/dev/null 2>&1; then
      _box_run='distrobox enter --'
    fi

    if [ -n "${_box_run:-}" ]; then
    _box_load_completion() {
        local cmd=$1
        complete -r "$cmd" 2>/dev/null

        local comp
        comp=$($_box_run "$cmd" completion bash 2>/dev/null)
        [[ -z "$comp" ]] && comp=$($_box_run cat "/usr/share/bash-completion/completions/$cmd" 2>/dev/null)
        [[ -z "$comp" ]] && return

        # 'complete -C <binary>' expects an executable, not a multi-word command,
        # so wrap it in a function that forwards through the container
        if [[ "$comp" =~ complete\ -C\ [^\ ]+\ ([a-zA-Z0-9_-]+) ]]; then
            local target="${BASH_REMATCH[1]}"
            local completer
            completer=$(sed -n "s/^complete -C \([^ ]*\) .*/\1/p" <<< "$comp")
            eval "_box_completer_${target}() {
                COMPREPLY=(\$(COMP_LINE=\"\$COMP_LINE\" COMP_POINT=\"\$COMP_POINT\" $_box_run ${completer} 2>/dev/null))
            }"
            complete -F "_box_completer_${target}" "$target"
            return 124
        fi

        eval "$comp"
        return 124
    }

    _box_register_completions() {
        local cmd func
        while IFS= read -r cmd; do
            func="_box_comp_${cmd//-/_}"
            eval "${func}() { _box_load_completion '${cmd}'; }"
            complete -F "$func" "$cmd"
        done < <(alias -p | sed -n "s/^alias \([a-zA-Z0-9_-]*\)='${_box_run} .*/\1/p")
    }
    _box_register_completions
    unset -f _box_register_completions
    fi
fi
