#!/usr/bin/env bash

readonly script_path="${BASH_SOURCE[0]:-$0}"
readonly script_dir="$(dirname "$(readlink -f "$script_path")")"

current_ws_idx=$(wmctrl -d | grep -F '*' | cut -d " " -f1)

current_windows=$(wmctrl -lx | awk -v cws="$current_ws_idx" '($2 == cws) {print $1}')
if [ -n "$current_windows" ]
then
    >&2 echo "Current workspace has windows on it; not deleting."
    exit 1
fi

num_workspaces=$(wmctrl -d | wc -l)

for i in $(seq "$((current_ws_idx + 2))" "$num_workspaces" )
do
    "$script_dir"/swap-workspaces.sh next
done

wmctrl -n $((num_workspaces - 1))
wmctrl -s "$current_ws_idx"
