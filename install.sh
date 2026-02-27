#!/bin/bash
# ============================================================
#  install.sh — dotfiles symlink installer
#  [FILL] Add each dotfile you want symlinked
# ============================================================
DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link() {
  local src="$DOTFILES_DIR/$1"
  local dst="$HOME/$2"
  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    echo "  BACKUP: $dst → $dst.bak"
    mv "$dst" "$dst.bak"
  fi
  ln -sf "$src" "$dst"
  echo "  LINKED: $dst → $src"
}

echo "Installing dotfiles..."
# [FILL] Add your symlink mappings:
# link ".bashrc"       ".bashrc"
# link ".vimrc"        ".vimrc"
# link ".gitconfig"    ".gitconfig"
echo "Done."
