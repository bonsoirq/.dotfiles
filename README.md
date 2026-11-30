# Dotfiles

Personal Linux/macOS config, symlinked into `~` with [GNU Stow](https://www.gnu.org/software/stow/).

## Layout

- `packages/` — one stow package per tool (fish, neovim, kitty, hyprland, ...)
- `shell/` — shared config sourced by bash/zsh/fish rc files
- `scripts/` — formatting and test scripts (fish)
- `src/` — Python helpers (run via `poetry run`)
- `Brewfile`, `yayfile`, `flatpakfile` — package manager dumps

## Setup

Requires `stow`.

```sh
./setup.sh
```

Stows common packages, plus `hyprland`/`opencode-sandbox` on Linux and `skhd` on macOS.
New tool: add `packages/<tool>/` and list it in `setup.sh`.

Secrets files (`zsh/secrets`, `opencode-sandbox/secrets`) are gitignored — create them locally.

## Dev dependencies

[mise](https://mise.jdx.dev) installs python, poetry, shfmt (`mise install`), then `poetry install`.
Install [StyLua](https://github.com/JohnnyMorganz/StyLua) manually.

## Formatting & tests

Scripts are fish, run with `fish`:

- `scripts/format.lua.sh` — StyLua, all Lua
- `scripts/format.bash.sh` — shfmt, `*.bash`
- `scripts/format.python.sh` — black, isort, flake8, mypy on `src/`
- `scripts/test.shell.sh` — cross-shell env/alias/PATH checks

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
