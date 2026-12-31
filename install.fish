#!/usr/bin/env fish

set -l dotfiles "$HOME/Projects/dotfiles"

function link --argument-names src dest
    if not test -e "$src"
        echo "Skipped $src (not found in dotfiles)"
        return
    end

    # Back up an existing real file/folder (not a symlink) before linking
    mkdir -p (dirname "$dest")
    if test -e "$dest"; and not test -L "$dest"
        mv "$dest" "$dest.BAK"
        echo "Backed up $dest -> $dest.BAK"
    end

    ln -sfn "$src" "$dest"
    echo "Linked $dest -> $src"
end

# Add your files or folders here:
link "$dotfiles/fish/config.fish" "$HOME/.config/fish/config.fish"
link "$dotfiles/fish/upd.fish" "$HOME/.config/fish/functions/upd.fish"
link "$dotfiles/fish/fish_greeting.fish" "$HOME/.config/fish/functions/fish_greeting.fish"
link "$dotfiles/fish/syshealth.fish" "$HOME/.config/fish/functions/syshealth.fish"
link "$dotfiles/ghostty/config.ghostty" "$HOME/.config/ghostty/config.ghostty"
link "$dotfiles/ghostty/boo-cursor.glsl" "$HOME/.config/ghostty/shaders/boo-cursor.glsl"
link "$dotfiles/starship/starship.toml" "$HOME/.config/starship.toml"
link "$dotfiles/fastfetch/config.jsonc" "$HOME/.config/fastfetch/config.jsonc"
link "$dotfiles/fastfetch/thinkpad.txt" "$HOME/.config/fastfetch/thinkpad.txt"
link "$dotfiles/lazygit/config.yml" "$HOME/.config/lazygit/config.yml"
link "$dotfiles/git/gitconfig" "$HOME/.gitconfig"
link "$dotfiles/delta/catppuccin.gitconfig" "$HOME/.config/delta/themes/catppuccin.gitconfig"
link "$dotfiles/bat/Catppuccin-Mocha.tmTheme" "$HOME/.config/bat/themes/Catppuccin-Mocha.tmTheme"
link "$dotfiles/bat/config" "$HOME/.config/bat/config"
link "$dotfiles/btop/catppuccin_mocha.theme" "$HOME/.config/btop/themes/catppuccin_mocha.theme"
link "$dotfiles/btop/btop.conf" "$HOME/.config/btop/btop.conf"
link "$dotfiles/harlequin/config.toml" "$HOME/.config/harlequin/config.toml"
