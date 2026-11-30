#!/bin/sh
# Format shell (shfmt) and Lua (stylua). Tools come from `mise install`.
set -eu
cd "$(dirname "$0")/.."
shfmt -l -w setup.sh shell scripts packages
stylua --config-path packages/neovim/.config/nvim/stylua.toml packages
