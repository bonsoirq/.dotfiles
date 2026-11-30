#!/usr/bin/env bash
# Format shell (shfmt) and Lua (stylua). Tools come from `mise install`.
set -eu
cd "$(dirname "$0")/.."
shfmt -l -w setup.sh shell scripts packages
stylua packages
