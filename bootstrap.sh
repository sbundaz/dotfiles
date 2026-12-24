#!/bin/bash

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup-$(date +%Y%m%d-%H%M%S)"

link() {
    local source="$1"
    local target="$2"

    mkdir -p "$(dirname "$target")"

    if [ -e "$target" ] && [ ! -L "$target" ]; then
        mkdir -p "$(dirname "$BACKUP_DIR/${target#"$HOME"/}")"
        mv "$target" "$BACKUP_DIR/${target#"$HOME"/}"
        echo "Backed up $target to $BACKUP_DIR"
    fi

    ln -sfn "$source" "$target"
    echo "Linked $target -> $source"
}

link "$DOTFILES_DIR/bash/.bashrc" ~/.bashrc
link "$DOTFILES_DIR/bash/.bash_aliases" ~/.bash_aliases
link "$DOTFILES_DIR/bash/.bash_logout" ~/.bash_logout

link "$DOTFILES_DIR/git/.gitconfig" ~/.gitconfig

link "$DOTFILES_DIR/nvim" ~/.config/nvim

link "$DOTFILES_DIR/ghostty/config" ~/.config/ghostty/config

link "$DOTFILES_DIR/docs/cman" ~/.cman
