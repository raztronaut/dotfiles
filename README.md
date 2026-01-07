# Dotfiles

My personal configuration files for macOS.

## Overview
This repository manages the configuration for my development environment. It includes settings for:
- **Zsh**: The shell of choice, using Oh My Zsh framework.
- **Powerlevel10k**: The prompt theme.
- **iTerm2**: Terminal configuration.

## Installation

### 1. Prerequisites
Ensure you have the following installed:
- [iTerm2](https://iterm2.com/)
- [Oh My Zsh](https://ohmyz.sh/)
- [Powerlevel10k](https://github.com/romkatv/powerlevel10k)
- [uv](https://github.com/astral/uv) (for Python management)
- [eza](https://github.com/eza-community/eza) (Modern ls replacement)
- [bat](https://github.com/sharkdp/bat) (Modern cat replacement)
- [zoxide](https://github.com/ajeetdsouza/zoxide) (Smarter cd)
- [fzf](https://github.com/junegunn/fzf) (Fuzzy Finder)
- [gh](https://cli.github.com/) (GitHub CLI)
- [tldr](https://tldr.sh/) (Simplified man pages)
- [thefuck](https://github.com/nvbn/thefuck) (Command corrector)
- [lazygit](https://github.com/jesseduffield/lazygit) (Terminal Git UI)
- [ripgrep](https://github.com/BurntSushi/ripgrep) (Search)
- [fd](https://github.com/sharkdp/fd) (Find)
- [mise](https://mise.jdx.dev/) (Env Manager)
- [yazi](https://yazi-rs.github.io/) (File Manager)
- [tree](https://oldmanprogrammer.net/source.php?dir=projects/tree) (Directory Listing)

### 2. Setup
To replicate this setup on a new machine:

1.  Clone this repository to your home folder:
    ```bash
    git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/Developer/dotfiles
    ```

2.  Create symlinks (backup existing files first):
    ```bash
    ln -s ~/Developer/dotfiles/.zshrc ~/.zshrc
    ln -s ~/Developer/dotfiles/.p10k.zsh ~/.p10k.zsh
    ```

3.  Reload the shell:
    ```bash
    source ~/.zshrc
    ```

## Structure
- `.zshrc`: Main shell configuration (sources other files).
- `.p10k.zsh`: Powerlevel10k theme configuration (visuals, icons).
- `aliases.zsh`: Custom aliases and overrides.
- `functions.zsh`: Custom helper functions (e.g., `copy-context`).
- `Brewfile`: Homebrew package snapshot for reproducibility.
