#!/usr/bin/env bash
# Remove leftovers of dropped dotfiles packages/tooling. Safe to rerun.
# Usage: scripts/cleanup.sh [--apply]   (default: dry run, only prints)
set -eu
cd "$(dirname "$0")/.."
apply=${1:-}

remove() {
	echo "remove: $1"
	if [ "$apply" = --apply ]; then
		rm -rf "$1" 2>/dev/null || echo "  failed (root-owned files?): sudo rm -rf '$1'"
	fi
}

# Dangling symlinks pointing into a package that no longer exists.
{
	find "$HOME" -maxdepth 1 -type l ! -exec test -e {} \; -print
	find "$HOME/.config" "$HOME/.local" -maxdepth 3 -type l ! -exec test -e {} \; -print 2>/dev/null || true
} | while IFS= read -r link; do
	case "$(readlink "$link")" in
	*.dotfiles/packages/*) remove "$link" ;;
	esac
done

# Obsolete files: Python tooling, old vim dir, LazyVim plugin data.
for path in \
	.venv \
	.mypy_cache \
	.vim/files/info \
	"$HOME/.local/share/nvim/lazy" \
	"$HOME/.local/share/nvim/lazy-rocks" \
	"$HOME/.local/state/nvim/lazy"; do
	if [ -e "$path" ]; then remove "$path"; fi
done

if [ "$apply" != --apply ]; then echo 'Dry run. Rerun with --apply to delete.'; fi
