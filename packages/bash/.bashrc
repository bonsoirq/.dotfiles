#
# ~/.bashrc
#
source ~/.dotfiles/shell/exports.sh
source ~/.dotfiles/shell/exports-$(uname).sh

# If not running interactively, don't do anything below
[[ $- != *i* ]] && return

source ~/.dotfiles/shell/aliases.sh

alias reload='source ~/.bashrc'
PS1='[\u@\h \W]\$ '

eval "$(mise activate bash)"
