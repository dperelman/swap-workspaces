#!/usr/bin/env bash

readonly script_path="${BASH_SOURCE[0]:-$0}"
readonly script_dir="$(dirname "$(readlink -f "$script_path")")"

current_ws_idx=$(wmctrl -d | grep -F '*' | cut -d " " -f1)
num_workspaces=$(wmctrl -d | wc -l)
wmctrl -n $((num_workspaces + 1))
wmctrl -s "$num_workspaces"

for i in $(seq "$num_workspaces" -1 "$((current_ws_idx + 2))")
do
    "$script_dir"/swap-workspaces.sh prev
done
