# Git Aliases Bootstrap

This repository contains custom `git-*` command scripts and a bootstrap script for new laptop setup.

## One-time setup

Run:

```bash
./start.sh
```

The script will:

1. Add the local `alias/` folder to your shell `PATH`.
2. Source `autocomplete/git-sw-completion.zsh` when your shell is `zsh`.
3. Add an `include.path` entry in `~/.gitconfig` for `git-aliases.gitconfig`.

After running, open a new shell (or source your shell RC file) to use the commands.

## Command help

All custom commands support:

```bash
<command> -h
<command> --help
```

Examples:

```bash
git wt -h
git qf --help
git worktree-delete -h
```

## Commands

| Git alias | Underlying command | What it does |
|---|---|---|
| `ca` | `git commit-all` | Stage all changes and commit in one step. |
| `f` | `git create-feature-branch` | Create and switch to a feature branch from upstream/origin default branch. |
| `pr` | `git create-pull-request` | Push current branch and open Bitbucket PR creation page. |
| `squash` | `git squash-commits` | Squash the last N commits into one. |
| `logg` | `git log-graph` | Show a compact graph-style log view. |
| `tidy` | `git delete-merged-branches` | Delete local branches (excluding `main`/`master`), optionally force. |
| `info` | `git show-raw-commit` | Show raw commit details (`HEAD` by default). |
| `undo` | `git undo` | Restore a file from `HEAD`, `master`, or a specified ref. |
| `qf` | `git quick-fetch` | Fetch only key remote branches quickly. |
| `pullc` | `git pull-current` | Fetch and merge only the current branch from origin. |
| `export` | `git export-branch-patch` | Export branch diff into patch/diff files under `./patches`. |
| `import` | `git import-branch-patch` | Apply a patch with 3-way merge fallback. |
| `wt` | `git create-worktree` | Create a new branch + sibling worktree. |
| `lwt` | `git worktree-list` | List worktrees with branch and latest commit info. |
| `swt` | `git worktree-switch` | Open a new shell in the target branch’s worktree. |
| `dwt` | `git worktree-delete` | Remove a branch worktree, optionally delete branch too. |
| `pwt` | `git worktree-prune` | Detect and prune stale worktrees. |
| `sw` | `git switch` | Built-in git switch alias with zsh completion support. |

Also available as utility subcommand:

| Utility command | What it does |
|---|---|
| `git current-branch` | Prints the current branch name. |
