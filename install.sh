#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STAMP="$(date +%Y%m%d-%H%M%S)"

link_file() {
  local src="$1"
  local dest="$2"

  mkdir -p "$(dirname "$dest")"

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mv "$dest" "${dest}.bak.${STAMP}"
  fi

  ln -s "$src" "$dest"
  printf 'linked %s -> %s\n' "$dest" "$src"
}

link_file "$ROOT/fish/config.fish" "$HOME/.config/fish/config.fish"
link_file "$ROOT/fish/fish_plugins" "$HOME/.config/fish/fish_plugins"
link_file "$ROOT/tmux/.tmux.conf" "$HOME/.tmux.conf"
link_file "$ROOT/zed/settings.json" "$HOME/.config/zed/settings.json"
link_file "$ROOT/zed/keymap.json" "$HOME/.config/zed/keymap.json"

printf '\nDone.\n'
printf 'For tmux plugins, open tmux and press prefix + I.\n'
