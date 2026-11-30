#!/usr/bin/env bash
set -eu

command -v stow >/dev/null || {
	echo 'stow command not found, install it first'
	exit 1
}

cd "$(dirname "$0")"

# Directories referenced by packages/vim/.vimrc.
mkdir -p .vim/files/{backup,swap,undo}

cd packages
echo "Setting stow directory to $PWD"

stow -t ~ {alacritty,cava,fish,neovim,bash,git,zsh,vim,kitty,mise}

case "$(uname)" in
Linux) stow -t ~ opencode-sandbox hyprland ;;
Darwin) stow -t ~ skhd ;;
esac
