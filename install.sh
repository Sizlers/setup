#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
home_dir="${HOME}"

link_file() {
  local src="$1"
  local dest="$2"

  mkdir -p "$(dirname "$dest")"

  if [[ -e "$dest" && ! -L "$dest" ]]; then
    mv "$dest" "$dest.bak-$(date +%s)"
  fi

  ln -sfn "$src" "$dest"
}

mkdir -p "$home_dir/.config"
link_file "$repo_root" "$home_dir/.config/dotfiles"

link_file "$repo_root/home/.zshrc" "$home_dir/.zshrc"
link_file "$repo_root/home/.p10k.zsh" "$home_dir/.p10k.zsh"
link_file "$repo_root/home/.tmux.conf" "$home_dir/.tmux.conf"

link_file "$repo_root/home/.config/helix/config.toml" "$home_dir/.config/helix/config.toml"
link_file "$repo_root/home/.config/helix/languages.toml" "$home_dir/.config/helix/languages.toml"
link_file "$repo_root/home/.config/lazygit/config.yml" "$home_dir/.config/lazygit/config.yml"
link_file "$repo_root/home/.config/opencode/config.json" "$home_dir/.config/opencode/config.json"

echo "Dotfiles installed."
