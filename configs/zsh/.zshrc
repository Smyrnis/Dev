# ~/.zshrc
# Simple, lightweight Linux Zsh config

# -----------------------------
# History
# -----------------------------
HISTFILE="$HOME/.zsh_history"
HISTSIZE=5000
SAVEHIST=5000

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt INC_APPEND_HISTORY

# -----------------------------
# Completion
# -----------------------------
autoload -Uz compinit

ZSH_COMPDUMP="${ZDOTDIR:-$HOME}/.zcompdump"

if [[ -f "$ZSH_COMPDUMP" && "$ZSH_COMPDUMP" -nt /usr/share/zsh/functions/Completion ]]; then
  compinit -C
else
  compinit
fi

zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
zstyle ':completion:*' squeeze-slashes true
zstyle ':completion:*' rehash true

if [[ -n "$LS_COLORS" ]]; then
  zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
fi

zmodload zsh/complist
bindkey -M menuselect '^[[Z' reverse-menu-complete

# -----------------------------
# Shell options
# -----------------------------
setopt AUTO_CD
setopt AUTO_PUSHD
setopt PUSHD_IGNORE_DUPS
setopt CORRECT
setopt INTERACTIVE_COMMENTS
setopt NO_BEEP

# -----------------------------
# Keybindings
# -----------------------------
bindkey -e
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward
bindkey '^[[H' beginning-of-line
bindkey '^[[F' end-of-line
bindkey '^R' history-incremental-search-backward

# -----------------------------
# Colors
# -----------------------------
autoload -Uz colors && colors

if command -v dircolors >/dev/null 2>&1; then
  eval "$(dircolors -b)"
fi

# -----------------------------
# Git branch helper
# -----------------------------
git_branch() {
  local branch

  branch=$(git symbolic-ref --short HEAD 2>/dev/null) || \
  branch=$(git rev-parse --short HEAD 2>/dev/null) || \
  return

  echo " ${fg[magenta]}(${branch})%f"
}

# -----------------------------
# Prompt
# user@machine dir git-branch
# -----------------------------
setopt PROMPT_SUBST

PROMPT='${fg[cyan]}%n%f@${fg[green]}%m%f ${fg[blue]}%~%f$(git_branch) %# '

# -----------------------------
# Aliases
# -----------------------------
alias ls='ls --color=auto'
#alias ll='ls -lah --color=auto'
#alias la='ls -A --color=auto'
#alias l='ls -CF --color=auto'

alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

alias grep='grep --color=auto'
alias egrep='egrep --color=auto'
alias fgrep='fgrep --color=auto'

alias g='git'
alias gs='git status'
alias ga='git add'
#alias gc='git commit'
alias gp='git push'
alias gl='git pull'
alias gd='git diff'
alias gb='git branch'
alias gco='git checkout'
alias gc='git commit -m'

# -----------------------------
# PATH additions
# -----------------------------
[[ -d "$HOME/bin" ]] && export PATH="$HOME/bin:$PATH"
[[ -d "$HOME/.local/bin" ]] && export PATH="$HOME/.local/bin:$PATH"

# -----------------------------
# Optional: fzf integration if installed
# -----------------------------
#if command -v fzf >/dev/null 2>&1; then
#  source <(fzf --zsh 2>/dev/null)
#fi