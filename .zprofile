# Login shells. macOS /etc/zprofile (path_helper) and Homebrew's shellenv both
# move system and Homebrew paths in front of what ~/.zshenv set, so restore the
# order here: mise shims, then ~/.local/bin, then Homebrew. This is where mise
# documents the shims (mise.jdx.dev/dev-tools/shims.html); ~/.zshrc adds
# `mise activate` for terminals you type in.
eval "$(/opt/homebrew/bin/brew shellenv)"
path=("$HOME/.local/share/mise/shims" "$HOME/.local/bin" $path)
export PATH="$HOME/.local/bin:$PATH"
