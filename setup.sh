#!/usr/bin/env bash
set -eu

command -v stow >/dev/null || {
	echo 'stow command not found, install it first'
	exit 1
}

cd "$(dirname "$0")"

# Directories referenced by packages/vim/.vimrc.
mkdir -p .vim/files/{backup,swap,undo}

stow -R -d packages -t ~ cava fish bash git zsh vim kitty mise

case "$(uname)" in
Linux) stow -R -d packages -t ~ opencode-sandbox hyprland ;;
Darwin) stow -R -d packages -t ~ skhd ;;
esac
