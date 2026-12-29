# Source system-provided fzf key bindings (version-matched to the installed fzf)
for _fzf_kb in /usr/share/fzf/shell/key-bindings.bash /usr/share/doc/fzf/examples/key-bindings.bash /run/host/usr/share/doc/fzf/examples/key-bindings.bash; do
  [ -r "$_fzf_kb" ] && . "$_fzf_kb" && break
done
unset _fzf_kb

# Rebind fzf file widget from Ctrl+T to Ctrl+F
if type -t fzf-file-widget >/dev/null 2>&1; then
  bind -m emacs-standard -r '\C-t'
  bind -m emacs-standard -x '"\C-f": fzf-file-widget'
elif type -t __fzf_select__ >/dev/null 2>&1; then
  bind -m emacs-standard -r '\C-t'
  bind -m emacs-standard '"\C-f": " \C-b\C-k \C-u`__fzf_select__`\e\C-e\C-\e(\C-a\C-y\C-h\C-e\e \C-y\ey\C-x\C-x\C-f\C-y\ey\C-_"'
fi
