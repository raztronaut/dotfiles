# Custom User Aliases
# -------------------
alias c="clear"
alias myip="curl ifconfig.me"
alias glog="git log --graph --pretty=format:'%Cred%h%Creset -%C(yellow)%d%Creset %s %Cgreen(%cr) %C(bold blue)<%an>%Creset' --abbrev-commit"

# Modern Replacements
alias cat="bat"
if [[ -t 1 ]]; then
  alias ls="eza --icons=always"
  alias ll="eza --icons=always --long --header --git"
  alias la="eza --icons=always --long --header --git --all"
else
  alias ls="eza"
  alias ll="eza --long --header"
  alias la="eza --long --header --all"
fi

# Modern Stack (2025)
alias y="yazi"
alias brew-dump="brew bundle dump --file=~/Developer/dotfiles/Brewfile --force"

# Documentation
alias help-me="bat ~/Developer/dotfiles/docs/CHEATSHEET.md"
alias manual="bat ~/Developer/dotfiles/docs/MANUAL.md"

# NPM Aliases
alias ni="npm install"
alias nrd="npm run dev"

# Navigation
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias .....="cd ../../../.."

# Git Essentials
alias gs="git status"
alias ga="git add ."
alias gc="git commit -m"
alias gp="git push"
alias gl="git pull"
alias gcb="git checkout -b"
alias gac="git add . && git commit -m" # Add & Commit

# GitHub CLI
alias repo="gh repo view --web"
alias pr="gh pr create"
alias prc="gh pr checkout"

# Undo/Reset
alias undo="git reset --soft HEAD~1"
alias nah="git reset --hard && git clean -df"
