# Dotfiles

Personal Linux/macOS dotfiles managed with GNU stow. No build/test/lint CI — verification is manual formatting scripts.

## Structure

- `packages/` — one stow package per tool (fish, neovim, hyprland, ...). `setup.sh` stows them to `~`, with a Linux-only and a Darwin-only set. Adding a new tool = new dir here + a line in `setup.sh`.
- `src/` — Python helpers, run via `poetry run python src/...`. `render.py` renders every `*.j2` in the repo root tree with `config.toml` as Jinja context (StrictUndefined) and writes the output next to the template with `.j2` stripped. Edit the `.j2` file, never the rendered output. Currently no `.j2` files exist; `colors.py` and `scheme.yml` are legacy color definitions not referenced by any script.
- `shell/` — shared shell config sourced by the shell rc files in `packages/`.
- `Brewfile`, `yayfile`, `flatpakfile` — package manager dumps; regen commands in `README.md`.
- Secrets (`zsh/secrets`, `**/opencode-sandbox/secrets`) are gitignored — never commit real values.

## Commands

- Deploy symlinks: `./setup.sh` (requires `stow`; also creates `.vim/files/{backup,info,swap}`). README says `setup.bash` — the file is actually `setup.sh`.
- Format: scripts in `scripts/` are fish scripts (`#!/usr/bin/env fish`), run them with fish, not bash:
  - `scripts/format.lua.sh` — stylua over all Lua files repo-wide (uses `fd`)
  - `scripts/format.bash.sh` — shfmt over `*.bash`
  - `scripts/format.python.sh` — black + isort + flake8 + mypy on `src/` via poetry
- Prettier is configured (`.prettierrc.json`) with Lua and shell plugins for editor use.

## Toolchain

- `mise` manages python/poetry/shfmt (`mise.toml`) and auto-creates `.venv` at repo root. StyLua is NOT managed by mise — install it manually.
- Python deps (jinja2, black, isort, flake8, mypy) are dev dependency-groups in `pyproject.toml` (`poetry install`); `package-mode = false`, requires Python >= 3.14.
