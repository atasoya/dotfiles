set -g fish_greeting

if status is-interactive
    fastfetch
end

starship init fish | source
set -gx EDITOR nvim
bind \ce edit_command_buffer
set -gx PATH /Users/atasoyata/.local/share/nvim-python/bin /Users/atasoyata/.local/share/nvm/v22.21.0/bin /Users/atasoyata/go/bin $PATH
set -gx NODE_ENV development
~/.local/bin/mise activate fish | source

# ZVM
set -gx ZVM_INSTALL "$HOME/.zvm/self"
set -gx PATH $PATH "$HOME/.zvm/bin"
set -gx PATH $PATH "$ZVM_INSTALL/"


# Added by Antigravity CLI installer
set -gx PATH "/Users/atasoyata/.local/bin" $PATH

# mimocode
fish_add_path /Users/atasoyata/.mimocode/bin
