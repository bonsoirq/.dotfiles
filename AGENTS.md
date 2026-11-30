# Dotfiles

Personal Linux/macOS dotfiles managed with GNU stow. No build/test/lint CI — verification is manual formatting scripts.

## Structure

- `packages/` — one stow package per tool (fish, kitty, hyprland, ...). `setup.sh` stows them to `~`, with a Linux-only and a Darwin-only set. Adding a new tool = new dir here + a line in `setup.sh`.
- `shell/` — shared shell config sourced by the shell rc files in `packages/`.
- `scripts/` — `format.sh`, `cleanup.sh` (bash) and `test-shells.fish` (fish).
- `Brewfile`, `yayfile`, `flatpakfile` — package manager dumps; regen commands in `README.md`.
- opencode-sandbox secrets (`**/opencode-sandbox/secrets`: `shared.env` for all projects + optional `<project-id>.env` overrides) are gitignored — never commit real values.

## Commands

- Deploy symlinks: `./setup.sh` (requires `stow`; also creates `.vim/files/{backup,swap,undo}`).
- Format: `scripts/format.sh` — shfmt over `setup.sh shell scripts packages` (detects sh/bash/zsh by extension or shebang) + stylua over `packages` using root `stylua.toml`.
- Cleanup: `scripts/cleanup.sh [--apply]` — after removing a package, deletes dangling `~` symlinks into `packages/` plus listed obsolete paths. Dry run by default.
- Test: `fish scripts/test-shells.fish` — cross-shell env/alias/PATH checks (needs bash, zsh, fish, mise).

## Toolchain

- `mise` installs shfmt and stylua (`mise.toml`, `mise install`). No other dev dependencies.
