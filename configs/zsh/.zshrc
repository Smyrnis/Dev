# =============================================================================
# .zshrc — your shell config
# =============================================================================

# Path to oh-my-zsh
export ZSH="$HOME/.oh-my-zsh"

# Theme — change this to whatever you want
# Popular: robbyrussell, agnoster, af-magic, pure
ZSH_THEME="robbyrussell"

# Plugins
plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
  docker
  fzf
)

if [[ -f "$ZSH/oh-my-zsh.sh" ]]; then
  source "$ZSH/oh-my-zsh.sh"
fi

# =============================================================================
# Environment
# =============================================================================

export EDITOR="zed --wait"        # change to nvim when you're ready
export VISUAL="$EDITOR"
export LANG="en_US.UTF-8"

# Path additions
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.cargo/bin:$PATH"    # Rust/Cargo
export PATH="/usr/local/bin:$PATH"

# =============================================================================
# Aliases
# =============================================================================

[[ -f "$HOME/.zsh_aliases" ]] && source "$HOME/.zsh_aliases"

# =============================================================================
# fzf
# =============================================================================

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

# =============================================================================
# Local overrides (not tracked in git)
# Put machine-specific stuff in ~/.zshrc.local
# =============================================================================

[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"
