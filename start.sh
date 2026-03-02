#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ALIAS_DIR="$ROOT_DIR/alias"
COMPLETE_FILE="$ROOT_DIR/autocomplete/git-sw-completion.zsh"
ALIASES_CONFIG="$ROOT_DIR/git-aliases.gitconfig"

BEGIN_MARKER="# >>> git-aliases-bootstrap >>>"
END_MARKER="# <<< git-aliases-bootstrap <<<"

if [[ ! -d "$ALIAS_DIR" ]]; then
  echo "Expected alias directory at: $ALIAS_DIR"
  exit 1
fi

if [[ ! -f "$ALIASES_CONFIG" ]]; then
  echo "Expected aliases config file at: $ALIASES_CONFIG"
  exit 1
fi

pick_shell_rc() {
  local shell_name
  shell_name="$(basename "${SHELL:-}")"
  case "$shell_name" in
    zsh) echo "$HOME/.zshrc" ;;
    bash) echo "$HOME/.bashrc" ;;
    *) echo "$HOME/.profile" ;;
  esac
}

ensure_shell_block() {
  local rc_file="$1"
  local include_completion="$2"
  local tmp

  mkdir -p "$(dirname "$rc_file")"
  touch "$rc_file"

  tmp="$(mktemp)"
  awk -v begin="$BEGIN_MARKER" -v end="$END_MARKER" '
    $0 == begin { skip = 1; next }
    $0 == end { skip = 0; next }
    !skip { print }
  ' "$rc_file" > "$tmp"
  mv "$tmp" "$rc_file"

  {
    echo ""
    echo "$BEGIN_MARKER"
    echo "case \":\$PATH:\" in *\":$ALIAS_DIR:\"*) ;; *) export PATH=\"$ALIAS_DIR:\$PATH\" ;; esac"
    if [[ "$include_completion" == "yes" ]]; then
      echo "if [[ -f \"$COMPLETE_FILE\" && -z \"\${_GIT_SW_COMPLETION_LOADED:-}\" ]]; then"
      echo "  source \"$COMPLETE_FILE\""
      echo "  export _GIT_SW_COMPLETION_LOADED=1"
      echo "fi"
    fi
    echo "$END_MARKER"
  } >> "$rc_file"
}

ensure_git_include() {
  local found=0
  local path
  while IFS= read -r path; do
    [[ "$path" == "$ALIASES_CONFIG" ]] && found=1
  done < <(git config --global --get-all include.path || true)

  if [[ "$found" -eq 0 ]]; then
    git config --global --add include.path "$ALIASES_CONFIG"
  fi
}

main() {
  local rc_file
  local include_completion="no"
  local shell_name

  shell_name="$(basename "${SHELL:-}")"
  rc_file="$(pick_shell_rc)"
  [[ "$shell_name" == "zsh" ]] && include_completion="yes"

  ensure_shell_block "$rc_file" "$include_completion"
  ensure_git_include

  echo "Updated shell config: $rc_file"
  echo "Ensured git include path: $ALIASES_CONFIG"
  echo ""
  echo "Open a new shell or run: source \"$rc_file\""
}

main "$@"
