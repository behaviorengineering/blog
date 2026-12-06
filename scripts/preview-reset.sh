#!/usr/bin/env bash
# Point site-preview at origin/main (or origin/master) in the preview worktree.
# Stays on branch site-preview. Force-with-lease pushes site-preview only.
# Usage: ./scripts/preview-reset.sh
# Env: PREVIEW_TREE, SKIP_PUSH=1
set -euo pipefail

ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"

MAIN_WORKTREE="$(git worktree list --porcelain | awk '/^worktree / { print $2; exit }')"
if [[ -z "$MAIN_WORKTREE" ]]; then
  echo "preview-reset: cannot resolve main worktree" >&2
  exit 1
fi

PREVIEW_TREE="${PREVIEW_TREE:-$(dirname "$MAIN_WORKTREE")/$(basename "$MAIN_WORKTREE")--preview}"
PREVIEW_BRANCH="site-preview"

git fetch origin

if git show-ref --verify --quiet refs/remotes/origin/main; then
  BASE=origin/main
elif git show-ref --verify --quiet refs/remotes/origin/master; then
  BASE=origin/master
else
  echo "preview-reset: neither origin/main nor origin/master exists" >&2
  exit 1
fi

ensure_preview_tree() {
  if [[ -d "$PREVIEW_TREE/.git" || -f "$PREVIEW_TREE/.git" ]]; then
    return 0
  fi
  if git show-ref --verify --quiet "refs/heads/site-preview"; then
    git worktree add "$PREVIEW_TREE" site-preview
    return 0
  fi
  if git show-ref --verify --quiet "refs/heads/site-dev"; then
    git worktree add "$PREVIEW_TREE" site-dev
    return 0
  fi
  if git show-ref --verify --quiet "refs/remotes/origin/site-preview"; then
    git worktree add "$PREVIEW_TREE" -b site-preview origin/site-preview
    return 0
  fi
  git worktree add "$PREVIEW_TREE" -b site-preview "$BASE"
}

ensure_preview_tree

HERE="$(git -C "$PREVIEW_TREE" rev-parse --abbrev-ref HEAD)"
if [[ "$HERE" == "site-dev" ]]; then
  git -C "$PREVIEW_TREE" branch -m site-preview
  HERE="site-preview"
fi
if [[ "$HERE" != "$PREVIEW_BRANCH" ]]; then
  git -C "$PREVIEW_TREE" switch "$PREVIEW_BRANCH"
fi

if [[ "$(git -C "$PREVIEW_TREE" rev-parse --abbrev-ref HEAD)" != "$PREVIEW_BRANCH" ]]; then
  echo "preview-reset: refuse to reset; preview HEAD is $(git -C "$PREVIEW_TREE" rev-parse --abbrev-ref HEAD), not $PREVIEW_BRANCH" >&2
  exit 1
fi

if ! git -C "$PREVIEW_TREE" diff-index --quiet HEAD --; then
  echo "preview-reset: refuse to reset; $PREVIEW_TREE has staged or unstaged tracked changes" >&2
  git -C "$PREVIEW_TREE" status -sb >&2
  exit 1
fi

git -C "$PREVIEW_TREE" reset --hard "$BASE"
git -C "$PREVIEW_TREE" submodule update --init --recursive

HEAD_SHA="$(git -C "$PREVIEW_TREE" rev-parse HEAD)"
BASE_SHA="$(git -C "$PREVIEW_TREE" rev-parse "$BASE")"
HERE="$(git -C "$PREVIEW_TREE" rev-parse --abbrev-ref HEAD)"
if [[ "$HERE" != "$PREVIEW_BRANCH" || "$HEAD_SHA" != "$BASE_SHA" ]]; then
  echo "preview-reset: after reset, expected $PREVIEW_BRANCH at $BASE_SHA, got $HERE at $HEAD_SHA" >&2
  exit 1
fi

if [[ "${SKIP_PUSH:-}" == "1" ]]; then
  echo "preview-reset: SKIP_PUSH=1; $PREVIEW_BRANCH in $PREVIEW_TREE now matches $BASE (not pushed)"
  exit 0
fi

git -C "$PREVIEW_TREE" push --force-with-lease origin "$PREVIEW_BRANCH"
echo "preview-reset: $PREVIEW_BRANCH in $PREVIEW_TREE now matches $BASE and was force-with-lease pushed"
