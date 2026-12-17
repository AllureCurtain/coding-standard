#!/usr/bin/env bash
set -euo pipefail

# Create a git worktree for a single task/issue following AGENTS.md conventions.
# Usage: ./scripts/new-worktree.sh <type>/<kebab-case-description> [worktree-slug]

BRANCH_RE='^(feat|fix|docs|refactor|test|chore|build|ci|perf)/[a-z0-9]+(-[a-z0-9]+)*$'
NUMERIC_RE='^[0-9]+$'
BANNED_DESC_RE='^(work|tmp|update)$'

usage() {
  echo "Usage: $0 <type>/<kebab-case-description> [worktree-slug]" >&2
  echo "Example: $0 feat/wallet-holds" >&2
  exit 2
}

if [[ $# -lt 1 || $# -gt 2 ]]; then
  usage
fi

branch="$1"
if [[ ! "$branch" =~ $BRANCH_RE ]]; then
  echo "Error: invalid branch name '$branch'." >&2
  echo "Expected <type>/<kebab-case-description> with type in: feat|fix|docs|refactor|test|chore|build|ci|perf." >&2
  exit 1
fi

desc="${branch#*/}"
first_seg="${desc%%-*}"
if [[ "$first_seg" =~ $NUMERIC_RE ]]; then
  echo "Error: branch description cannot start with an all-numeric segment ('$first_seg')." >&2
  echo "Link issues in the PR title/body with 'Closes #123' instead." >&2
  exit 1
fi

if [[ "$desc" =~ $BANNED_DESC_RE ]]; then
  echo "Error: branch description '$desc' is too generic; state the outcome instead." >&2
  exit 1
fi

slug="${2:-$desc}"
if [[ -z "$slug" || "$slug" == *"/"* || "$slug" == *".."* ]]; then
  echo "Error: worktree slug '$slug' must be a single path segment without '/' or '..'." >&2
  exit 1
fi

git_common_dir="$(cd "$(git rev-parse --git-common-dir)" && pwd)"
repo_root="$(dirname "$git_common_dir")"
wt_dir="$repo_root/.worktrees/$slug"

if [[ -e "$wt_dir" ]]; then
  echo "Error: worktree directory already exists: $wt_dir" >&2
  exit 1
fi

base_ref="main"
if git -C "$repo_root" remote get-url origin >/dev/null 2>&1; then
  git -C "$repo_root" fetch origin main
  base_ref="origin/main"
fi

mkdir -p "$repo_root/.worktrees"
git -C "$repo_root" worktree add "$wt_dir" -b "$branch" "$base_ref"

if [[ -f "$repo_root/.env" && ! -e "$wt_dir/.env" ]]; then
  ln -s "$repo_root/.env" "$wt_dir/.env"
  echo "Linked root .env -> $wt_dir/.env"
fi

echo "Worktree ready: $wt_dir (branch: $branch, base: $base_ref)"
echo "Remember to install project dependencies inside the worktree before running checks."
