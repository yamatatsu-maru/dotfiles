#!/bin/bash

set -eu

repo_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
code_dir="$HOME/Library/Application Support/Code/User"
nvim_dir="${XDG_CONFIG_HOME:-$HOME/.config}/${NVIM_APPNAME:-nvim}"
failed=0

link_config() {
  local source=$1 target=$2

  if [[ -L "$target" && "$(readlink "$target")" == "$source" ]]; then
    return
  fi
  if [[ -e "$target" || -L "$target" ]]; then
    printf 'Existing configuration: %s\n' "$target" >&2
    failed=1
    return
  fi

  mkdir -p -- "$(dirname -- "$target")"
  ln -s -- "$source" "$target"
}

link_config "$repo_dir/.zshrc" "$HOME/.zshrc"
for file in settings.json keybindings.json; do
  link_config "$repo_dir/vscode/$file" "$code_dir/$file"
done

if [[ -e "$nvim_dir/init.lua" || -L "$nvim_dir/init.lua" ]]; then
  printf 'Existing Neovim configuration: %s\n' "$nvim_dir/init.lua" >&2
  failed=1
else
  for file in init.vim dein.toml dein_lazy.toml; do
    link_config "$repo_dir/nvim/$file" "$nvim_dir/$file"
  done
fi

exit "$failed"
