# Interactive shells only. PATH and agent keys are set for every shell in
# ~/.zshenv, and re-ordered for login shells in ~/.zprofile.

# Agents and scripts often run `zsh -i -c` with no terminal. Stop before the
# prompt, plugins and aliases: gitstatus can hang without a tty, and aliases
# such as cat=bat must not change what an agent's command does.
[[ -o interactive && -t 0 ]] || return

# Powerlevel10k instant prompt. Keep near the top; anything that may prompt for
# input goes above it.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"
plugins=(git zsh-autosuggestions zsh-syntax-highlighting npm brew macos vscode)
source $ZSH/oh-my-zsh.sh

test -e "$HOME/.iterm2_shell_integration.zsh" && source "$HOME/.iterm2_shell_integration.zsh"

# Tools. mise activate switches node etc. as you cd between projects.
eval "$(mise activate zsh)"
eval "$(zoxide init zsh)"
source <(fzf --zsh)

# thefuck takes ~80 ms to set up, so load it the first time it's used.
fuck() { unfunction fuck; eval "$(thefuck --alias)"; fuck "$@"; }

# Mole's completion takes ~180 ms to generate: cache it, refresh when mole updates.
_mole_completion="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/mole-completion.zsh"
if (( $+commands[mole] )); then
  if [[ ! -s $_mole_completion || $commands[mole] -nt $_mole_completion ]]; then
    mkdir -p "${_mole_completion:h}" && mole completion zsh >| "$_mole_completion" 2>/dev/null
  fi
  source "$_mole_completion"
fi
unset _mole_completion

# Personal aliases and functions.
[[ -f ~/Developer/dotfiles/aliases.zsh ]] && source ~/Developer/dotfiles/aliases.zsh
[[ -f ~/Developer/dotfiles/functions.zsh ]] && source ~/Developer/dotfiles/functions.zsh

# Prompt. Run `p10k configure` or edit ~/.p10k.zsh to change it.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
