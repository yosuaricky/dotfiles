fish_add_path -g ~/.local/bin
set -gx EDITOR nvim
set -gx VISUAL nvim
set -gx SUDO_EDITOR nvim

if status is-interactive
    # Commands to run in interactive sessions can go here

    # Tool initializations
    starship init fish | source
    zoxide init fish | source
    fnm env --use-on-cd --shell fish | source
    fzf --fish | source

    # Set fzf theme
    set -gx FZF_DEFAULT_OPTS "--color=bg+:#313244,bg:#1e1e2e,spinner:#f5e0dc,hl:#f38ba8 --color=fg:#cdd6f4,header:#f38ba8,info:#cba6f7,pointer:#f5e0dc --color=marker:#b4befe,fg+:#cdd6f4,prompt:#cba6f7,hl+:#f38ba8 --color=selected-bg:#45475a --color=border:#6c7086,label:#cdd6f4 --multi"

    # Aliases
    alias upd="sudo pacman -Syu && rustup update"
    alias hist="history --show-time='%F %T '"
    alias v="nvim"
    alias ls="eza --icons --group-directories-first"
    alias ll="eza -la --icons --group-directories-first --git"
    alias lt="eza --tree --level=2 --icons=auto"
    alias cat="bat --paging=never"
    alias top="btop"
    alias lg="lazygit"
end
