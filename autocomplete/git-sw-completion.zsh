# Git completion helpers for `git sw` alias → `git switch`

# Ensure Homebrew zsh completions are on $fpath (Apple Silicon then Intel)
[[ -d /opt/homebrew/share/zsh/site-functions ]] && fpath+=(/opt/homebrew/share/zsh/site-functions)
[[ -d /usr/local/share/zsh/site-functions ]] && fpath+=(/usr/local/share/zsh/site-functions)

# Initialize completion system (idempotent)
autoload -Uz compinit colors
compinit -i
colors
zmodload zsh/complist

# Completion UI & colors
zstyle ':completion:*' menu select
zstyle ':completion:*' group-name ''
zstyle ':completion:*:descriptions' format '%F{yellow}%d%f'
zstyle ':completion:*:messages'     format '%F{magenta}%d%f'
zstyle ':completion:*:warnings'     format '%F{red}%d%f'
# Use LS_COLORS for item coloring (dirs, symlinks, etc.)
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}

# Make git aliases complete like their real subcommands
zstyle ':completion:*:*:git:*' aliases true

# Prefer only branch heads when completing for `git switch`
zstyle ':completion:*:*:git-switch:*' tag-order 'heads'

# Tell zsh there is a git user-command `sw` (maps to switch)
zstyle ':completion:*:*:git:*' user-commands sw:'alias to switch'

# Delegate completion function so `_git-sw` reuses `_git-switch`
autoload -Uz _git-switch
_git-sw() { _git-switch "$@" }

# If you haven't set the alias yet, run once:
#   git config --global alias.sw switch

