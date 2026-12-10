# Ubuntu Server Dotfiles

My personal configuration files for Ubuntu servers (zsh, Starship, Atuin, eza, micro).

Companion to my [macOS dotfiles](https://github.com/lionelhenne/dotfiles).

## Installation

```bash
sudo apt install -y zsh starship atuin eza micro fd-find stow zsh-autosuggestions zsh-syntax-highlighting
git clone https://github.com/lionelhenne/dotfiles-ubuntu.git ~/.dotfiles
cd ~/.dotfiles && stow .
sudo chsh -s /usr/bin/zsh "$USER"
```
