source ~/.dotfiles/shell/exports.sh
source ~/.dotfiles/shell/exports-$(uname).sh
source ~/.dotfiles/shell/aliases.sh
source ~/.dotfiles/shell/defaults.zsh
source ~/.dotfiles/shell/prompt.zsh

alias reload='source ~/.zshrc'

eval "$(mise activate zsh)"