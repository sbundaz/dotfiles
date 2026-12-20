#!/bin/bash

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

ln -sf "$DOTFILES_DIR/bash/.bashrc" ~/.bashrc
ln -sf "$DOTFILES_DIR/bash/.bash_aliases" ~/.bash_aliases
ln -sf "$DOTFILES_DIR/bash/.bash_logout" ~/.bash_logout

ln -sf "$DOTFILES_DIR/git/.gitconfig" ~/.gitconfig
