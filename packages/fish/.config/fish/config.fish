if status is-interactive
    # Commands to run in interactive sessions can go here
    source ~/.dotfiles/shell/aliases.bash
    test -f ~/.dotfiles/shell/secrets.bash; and source ~/.dotfiles/shell/secrets.bash
    source ~/.dotfiles/shell/exports.fish

    set -l platform_specific_config ~/.dotfiles/shell/exports-$(uname).fish
    if [ -e $platform_specific_config ]
        source $platform_specific_config
    end

    alias reload='source ~/.config/fish/config.fish'

    mise activate fish | source
end
