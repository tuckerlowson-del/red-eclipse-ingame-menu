#!/usr/bin/env bash
set -euo pipefail
if [ "$#" -ne 1 ] || [ ! -d "$1" ]; then
  printf 'Usage: %s EXISTING_GAME_HOME_DIRECTORY\n' "$0" >&2
  exit 1
fi
dest="$1/re-menu-design.cfg"
if [ -e "$dest" ]; then
  printf 'Refusing to overwrite %s\n' "$dest" >&2
  exit 1
fi
cp -n -- "$(dirname -- "$0")/menu.cfg" "$dest"
printf 'Installed %s\n' "$dest"
