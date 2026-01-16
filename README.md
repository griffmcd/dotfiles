# Dotfiles

Minimal, fast development environment configuration for tmux + nvim.

## Features

### Neovim
- **Plugin Manager**: lazy.nvim (fast and minimal)
- **LSP Support**: TypeScript/JavaScript, Python, Elixir, GDScript, Lua
- **Completion**: nvim-cmp with LSP integration
- **Syntax Highlighting**: Treesitter
- **Fuzzy Finder**: Telescope
- **File Explorer**: nvim-tree
- **Mini.nvim**: Auto-pairs, commenting, surround, statusline
- **Git Integration**: gitsigns
- **Color Scheme**: Tokyo Night

### Tmux
- **Nested Session Support**: Ctrl-b (local) / Ctrl-a (remote)
- **Vi Mode**: Vi-style copy/paste
- **System Clipboard**: Integration with xclip
- **Mouse Support**: Enabled
- **Vim-like Navigation**: h/j/k/l for pane switching
- **Better Defaults**: Sensible settings for development

## Installation

### Prerequisites

```bash
# Arch Linux
sudo pacman -S tmux xclip neovim git

# Optional: Install Node.js for TS/JS LSP
sudo pacman -S nodejs npm

# Optional: Install Python tools
sudo pacman -S python python-pip
```

### Install Dotfiles

1. Clone this repository:
```bash
git clone <your-repo-url> ~/dotfiles
cd ~/dotfiles
```

2. Run the installation script:
```bash
./install.sh
```

This will:
- Create symlinks from `~/.config/nvim` to `~/dotfiles/nvim`
- Create symlink from `~/.tmux.conf` to `~/dotfiles/tmux/tmux.conf`
- Backup any existing configurations

3. Install LSP servers:

Open nvim and run `:Mason` to install LSP servers via Mason, or install manually:

```bash
# TypeScript/JavaScript
npm install -g typescript-language-server typescript

# Python
pip install pyright

# Elixir (requires Elixir to be installed)
# Install from AUR or build from source
# https://github.com/elixir-lsp/elixir-ls

# GDScript LSP comes with Godot editor
```

4. Start nvim - plugins will install automatically on first launch

## Usage

### Neovim Key Bindings

Leader key: `Space`

#### General
- `<leader>w` - Save file
- `<leader>q` - Quit
- `<leader>nh` - Clear search highlights

#### Window Management
- `<leader>sv` - Split vertically
- `<leader>sh` - Split horizontally
- `<leader>se` - Make splits equal
- `<leader>sx` - Close split
- `Ctrl-h/j/k/l` - Navigate splits

#### File Navigation (Telescope)
- `<leader>ff` - Find files
- `<leader>fr` - Recent files
- `<leader>fs` - Live grep (search in files)
- `<leader>fb` - Find buffers
- `<leader>fh` - Help tags

#### File Explorer
- `<leader>ee` - Toggle file explorer
- `<leader>ef` - Find current file in explorer

#### LSP
- `gd` - Go to definition
- `gr` - Show references
- `K` - Hover documentation
- `<leader>rn` - Rename symbol
- `<leader>ca` - Code action
- `[d` - Previous diagnostic
- `]d` - Next diagnostic
- `<leader>d` - Show line diagnostics

#### Completion
- `Ctrl-Space` - Trigger completion
- `Ctrl-j/k` - Navigate suggestions
- `Tab` - Select next item / expand snippet
- `Enter` - Confirm selection

### Tmux Key Bindings

Local prefix: `Ctrl-b`
Remote prefix: `Ctrl-a` (when in nested session)

#### General
- `Ctrl-b r` - Reload config
- `Ctrl-b a` - Send prefix to nested session
- `F12` - Toggle between local/remote tmux

#### Panes
- `Ctrl-b |` - Split vertically
- `Ctrl-b -` - Split horizontally
- `Ctrl-b h/j/k/l` - Navigate panes (vim-like)
- `Ctrl-b Arrow` - Resize pane

#### Windows
- `Alt-H` - Previous window
- `Alt-L` - Next window

#### Copy Mode (Vi-style)
- `Ctrl-b [` - Enter copy mode
- `v` - Start selection
- `y` - Yank to clipboard
- `Ctrl-b ]` - Paste

## Remote Server Setup

For working with remote servers (e.g., DigitalOcean droplet):

1. Clone dotfiles on remote:
```bash
ssh user@remote
git clone <your-repo-url> ~/dotfiles
cd ~/dotfiles
./install.sh
```

2. Configure remote tmux to use Ctrl-a prefix:

Edit `~/.tmux.conf` and uncomment these lines:
```bash
unbind C-b
set -g prefix C-a
bind C-a send-prefix
```

Or use sed:
```bash
sed -i 's/# unbind C-b/unbind C-b/' ~/.tmux.conf
sed -i 's/# set -g prefix C-a/set -g prefix C-a/' ~/.tmux.conf
```

3. Restart tmux or reload config

### Nested Tmux Workflow

```bash
# Local machine
tmux new -s dev              # Start local session (Ctrl-b prefix)

# In local tmux, SSH to remote
ssh user@remote

# On remote
tmux new -s work             # Start remote session (Ctrl-a prefix)

# Now:
# - Ctrl-b manages local tmux
# - Ctrl-a manages remote tmux
# - Ctrl-b a sends Ctrl-a to remote (if needed)
```

## File Structure

```
~/dotfiles/
├── nvim/
│   ├── init.lua                    # Entry point
│   └── lua/
│       ├── config/
│       │   ├── options.lua         # Editor options
│       │   └── keymaps.lua         # Key mappings
│       └── plugins/
│           ├── init.lua            # Plugin list
│           ├── lsp.lua             # LSP config
│           ├── completion.lua      # nvim-cmp
│           ├── treesitter.lua      # Syntax highlighting
│           └── ui.lua              # Telescope, file explorer
├── tmux/
│   └── tmux.conf                   # Tmux config
├── install.sh                       # Installation script
├── .gitignore
└── README.md
```

## Customization

### Adding New Plugins

Edit `~/dotfiles/nvim/lua/plugins/init.lua` or create new files in `~/dotfiles/nvim/lua/plugins/`

### Changing Color Scheme

Edit `~/dotfiles/nvim/lua/plugins/init.lua` and change the colorscheme plugin.

### Adding LSP Servers

Edit `~/dotfiles/nvim/lua/plugins/lsp.lua` and add new server configurations.

## Troubleshooting

### Plugins not loading
- Run `:Lazy` in nvim to check plugin status
- Run `:Lazy sync` to update plugins

### LSP not working
- Run `:LspInfo` to check if server is running
- Install LSP server: `:Mason` or manually via npm/pip
- Restart LSP: `<leader>rs`

### Tmux clipboard not working
- Ensure xclip is installed: `sudo pacman -S xclip`
- For Wayland, use wl-clipboard instead

### Nested tmux issues
- Press F12 to toggle between local/remote mode
- Ensure remote tmux uses Ctrl-a prefix

## Maintaining

### Updating Plugins
```bash
# In nvim
:Lazy update
```

### Syncing Across Machines
```bash
# On current machine
cd ~/dotfiles
git add .
git commit -m "Update config"
git push

# On other machine
cd ~/dotfiles
git pull
```

## License

MIT
