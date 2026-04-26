#!/usr/bin/env bash

# Bash strict mode: http://redsymbol.net/articles/unofficial-bash-strict-mode/
set -o nounset   # Using an undefined variable is fatal
set -o errexit   # A sub-process/shell returning non-zero is fatal

py_helper() {
  pipx run --spec https://git.aweirdimagination.net/perelman/rename-desktop/archive/main.zip "$@"
}

function init() {
  # Get the names of all the workspaces
  ws_names=()
  while read -r name; do
    ws_names+=("$name")
    # https://stackoverflow.com/a/60078063
    # https://stackoverflow.com/a/54773798 (not sure why reverse here)
    zenity_buttons=(--extra-button "$name" "${zenity_buttons[@]}")
  done < <(py_helper get-desktop-name --all)
}

init "$@"

# Get target workspace name via zenity
# https://stackoverflow.com/a/37999446
target_name=$(zenity --question --switch --title="Target workspace" \
    --text="Select workspace to move windows to. Left-click on windows to move them; any other mouse button when done." "${zenity_buttons[@]}" || true)
echo "Moving to $target_name"

for i in "${!ws_names[@]}"; do
    if [[ "${ws_names[$i]}" == "$target_name" ]]; then
        target_index=$i
    fi
done

while xdotool selectwindow set_desktop_for_window "$target_index"
do
    true
done
