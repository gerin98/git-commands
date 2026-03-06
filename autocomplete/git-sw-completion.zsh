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
# Also scope this preference to `sw` alias contexts.
zstyle ':completion:*:*:git-sw:*' tag-order 'heads'
zstyle ':completion:*:*:git:*:sw:*' tag-order 'heads'

# Tell zsh there is a git user-command `sw` (maps to switch)
zstyle ':completion:*:*:git:*' user-commands sw:'alias to switch'

# Remove stale handler from older versions.
unfunction _git-sw 2>/dev/null || true

# Complete `git sw` exactly like `git switch`.
_git_sw() {
  emulate -L zsh
  local -a branches

  # For option completion, defer to upstream git switch completion.
  if [[ "${cur:-}" == --* ]] && (( $+functions[_git_switch] )); then
    _git_switch "$@"
    _ret=0
    return 0
  fi

  # Complete only local branch heads for `git sw`.
  branches=(${(f)"$(git for-each-ref --format='%(refname:short)' refs/heads 2>/dev/null)"})
  compadd -Q -S ' ' -- $branches && _ret=0

  # Prevent fallback to file/default completion when no matches are found.
  _ret=0
  return 0
}

# Back-compat shim for older wiring that invoked `_git-switch`.
_git-switch() {
  _git_sw "$@"
}

# If you haven't set the alias yet, run once:
#   git config --global alias.sw switch
