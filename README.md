# Dotfiles

Personal Linux/macOS config, symlinked into `~` with [GNU Stow](https://www.gnu.org/software/stow/).

## Layout

- `packages/` — one stow package per tool (fish, kitty, hyprland, ...)
- `shell/` — shared config sourced by bash/zsh/fish rc files
- `scripts/` — formatting (sh) and test (fish) scripts
- `Brewfile`, `yayfile`, `flatpakfile` — package manager dumps

## Setup

Requires `stow`.

```sh
./setup.sh
```

Stows common packages, plus `hyprland`/`opencode-sandbox` on Linux and `skhd` on macOS.
New tool: add `packages/<tool>/` and list it in `setup.sh`.

Secrets files (`shell/secrets.bash`, `~/.config/opencode-sandbox/secrets`) are gitignored — create them locally.

## Dev dependencies

[mise](https://mise.jdx.dev) installs shfmt and StyLua: `mise install`.

## Formatting & tests

- `scripts/format.sh` — shfmt (sh/bash/zsh) + StyLua (Lua), POSIX sh
- `scripts/cleanup.sh [--apply]` — remove dangling symlinks of dropped packages + obsolete files (dry run by default); run after pulling a package removal
- `fish scripts/test.shell.fish` — cross-shell env/alias/PATH checks (needs bash, zsh, fish, mise)

## Package manager dumps

Commands assume the repo is at `~/.dotfiles`.

### Homebrew

```sh
brew bundle dump --file=- > ~/.dotfiles/Brewfile         # dump
brew bundle --file ~/.dotfiles/Brewfile                  # restore
```

### yay

```sh
yay -Qqet > ~/.dotfiles/yayfile                          # dump: explicit, unrequired, names only
yay -S --needed - < ~/.dotfiles/yayfile                  # restore
```

### Flatpak

```sh
flatpak list --app --columns=origin,application > ~/.dotfiles/flatpakfile   # dump
xargs -n2 flatpak install -y --noninteractive < ~/.dotfiles/flatpakfile     # restore
```

Non-flathub remotes must be added (`flatpak remote-add`) before restore.
