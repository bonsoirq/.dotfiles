source ~/.dotfiles/shell/exports.bash
source ~/.dotfiles/shell/exports-$(uname).bash
source ~/.dotfiles/shell/aliases.bash
source ~/.dotfiles/shell/defaults.zsh
source ~/.dotfiles/shell/prompt.zsh

alias reload='source ~/.zshrc'

eval "$(mise activate zsh)"