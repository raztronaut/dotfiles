typeset -U path PATH  # drop duplicate PATH entries
# Homebrew and mise shims for every shell, including bare non-interactive `zsh -c`
# (agents, daemons). Static paths: no subprocess, no output.
# Login shells re-apply this order in ~/.zprofile (macOS path_helper reorders PATH).
path=("$HOME/.local/share/mise/shims" "$HOME/.local/bin" /opt/homebrew/bin /opt/homebrew/sbin /usr/local/bin $path)

# Machine-specific and secret-adjacent lines (agent keys, 1Password account) live in
# ~/.zshenv.local, which is not in this repo.
[[ -r "$HOME/.zshenv.local" ]] && source "$HOME/.zshenv.local"
