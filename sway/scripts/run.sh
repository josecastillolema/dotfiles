#!/bin/bash
# Usage: run.sh <command> <workspace> <app_id_pattern>
# If <command> is a Flatpak app ID not found in PATH, falls back to <app_id_pattern> as command.

launch_cmd="$1"
if [[ "$1" == *.*.* ]] && ! command -v "$1" >/dev/null 2>&1; then
  launch_cmd="$3"
fi

ws_has_app=$(swaymsg -t get_tree | jq --arg ws "$2" --arg app "$3" '
  [.nodes[].nodes[] | select(.name == $ws) |
   .nodes[]?, .floating_nodes[]? | recurse(.nodes[]?, .floating_nodes[]?) |
   select(.type == "con" and ((.app_id // .window_properties.class // "") | test($app; "i")))] | length > 0')

if [[ "$ws_has_app" != "true" ]]; then
  $launch_cmd
elif [[ $(swaymsg -t get_workspaces | jq '.[] | select(.focused==true) | .name' | tr -cd '[:digit:]\n') == "$2" ]]; then
  $launch_cmd
else
  swaymsg workspace $2
fi
