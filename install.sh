#!/bin/bash

# Dotfiles installation script
# Creates symlinks from ~/.config to ~/dotfiles

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}==================================${NC}"
echo -e "${GREEN}  Dotfiles Installation Script   ${NC}"
echo -e "${GREEN}==================================${NC}"
echo ""

# Get the directory where this script lives
DOTFILES_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
BACKUP_DIR="$HOME/.dotfiles_backup_$(date +%Y%m%d_%H%M%S)"

echo -e "${YELLOW}Dotfiles directory: $DOTFILES_DIR${NC}"
echo ""

# Function to backup and create symlink
create_symlink() {
    local source=$1
    local target=$2

    # Create parent directory if it doesn't exist
    mkdir -p "$(dirname "$target")"

    # If target exists and is not a symlink, back it up
    if [ -e "$target" ] && [ ! -L "$target" ]; then
        echo -e "${YELLOW}Backing up existing: $target${NC}"
        mkdir -p "$BACKUP_DIR"
        mv "$target" "$BACKUP_DIR/"
    fi

    # If target is already a symlink, remove it
    if [ -L "$target" ]; then
        echo -e "${YELLOW}Removing existing symlink: $target${NC}"
        rm "$target"
    fi

    # Create the symlink
    echo -e "${GREEN}Creating symlink: $target -> $source${NC}"
    ln -s "$source" "$target"
}

# Neovim configuration
echo -e "${YELLOW}Installing Neovim configuration...${NC}"
create_symlink "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"

# Tmux configuration
echo -e "${YELLOW}Installing Tmux configuration...${NC}"
create_symlink "$DOTFILES_DIR/tmux/tmux.conf" "$HOME/.tmux.conf"

echo ""
echo -e "${GREEN}==================================${NC}"
echo -e "${GREEN}  Installation Complete!          ${NC}"
echo -e "${GREEN}==================================${NC}"
echo ""

if [ -d "$BACKUP_DIR" ]; then
    echo -e "${YELLOW}Previous configurations backed up to:${NC}"
    echo -e "${YELLOW}$BACKUP_DIR${NC}"
    echo ""
fi

echo -e "${GREEN}Symlinks created:${NC}"
echo -e "  ~/.config/nvim -> $DOTFILES_DIR/nvim"
echo -e "  ~/.tmux.conf -> $DOTFILES_DIR/tmux/tmux.conf"
echo ""

echo -e "${YELLOW}Next steps:${NC}"
echo -e "  1. Make sure tmux and xclip are installed: ${GREEN}sudo pacman -S tmux xclip${NC}"
echo -e "  2. Open nvim - plugins will install automatically"
echo -e "  3. Install LSP servers:"
echo -e "     - Open nvim and run ${GREEN}:Mason${NC} to install LSP servers"
echo -e "     - Or install manually:"
echo -e "       ${GREEN}npm install -g typescript-language-server typescript${NC}"
echo -e "       ${GREEN}pip install pyright${NC}"
echo -e "  4. Start tmux and enjoy!"
echo ""
echo -e "${GREEN}For remote server setup:${NC}"
echo -e "  1. Clone this repo on remote: ${GREEN}git clone <your-repo-url> ~/dotfiles${NC}"
echo -e "  2. Run install.sh on remote"
echo -e "  3. Edit remote ~/.tmux.conf to use Ctrl-a as prefix"
echo -e "     ${GREEN}sed -i 's/# unbind C-b/unbind C-b/' ~/.tmux.conf${NC}"
echo -e "     ${GREEN}sed -i 's/# set -g prefix C-a/set -g prefix C-a/' ~/.tmux.conf${NC}"
echo ""
