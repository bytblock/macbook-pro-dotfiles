# MacBook Pro Dotfiles

Personal dotfiles for macOS development environment.

## What's included

- **skhd** - Hotkey daemon config with window management keybindings
- **yabai** - Tiling window manager config
- **ghostty** - Terminal emulator config
- **alacritty** - Terminal emulator config
- **kitty** - Terminal emulator config
- **nvim** - Neovim (LazyVim) config
- **lazygit** - Git TUI config
- **starship** - Shell prompt config
- **zshrc / zprofile** - Zsh shell config
- **gitconfig** - Git config

## Installation

```bash
# Clone the repo
git clone https://github.com/bytblock/macbook-pro-dotfiles.git ~/macbook-pro-dotfiles

# Symlink configs (example)
ln -sf ~/macbook-pro-dotfiles/.config/skhd ~/.config/skhd
ln -sf ~/macbook-pro-dotfiles/.config/yabai ~/.config/yabai
ln -sf ~/macbook-pro-dotfiles/.config/ghostty ~/.config/ghostty
ln -sf ~/macbook-pro-dotfiles/.config/nvim ~/.config/nvim
ln -sf ~/macbook-pro-dotfiles/.config/alacritty ~/.config/alacritty
ln -sf ~/macbook-pro-dotfiles/.config/kitty ~/.config/kitty
ln -sf ~/macbook-pro-dotfiles/.config/lazygit ~/.config/lazygit
ln -sf ~/macbook-pro-dotfiles/.config/starship.toml ~/.config/starship.toml
ln -sf ~/macbook-pro-dotfiles/.zshrc ~/.zshrc
ln -sf ~/macbook-pro-dotfiles/.zprofile ~/.zprofile
ln -sf ~/macbook-pro-dotfiles/.gitconfig ~/.gitconfig
```
