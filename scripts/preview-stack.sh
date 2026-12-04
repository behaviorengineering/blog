#!/usr/bin/env bash
# Merge a feat branch into the local site-preview worktree, refresh calendar, push site-preview.
# Usage: ./scripts/preview-stack.sh [branch]
# Env: BRANCH, PREVIEW_TREE, SKIP_PUSH=1
set -euo pipefail

SOURCE="${1:-${BRANCH:-}}"
ROOT="$(git rev-parse --show-toplevel)"
cd "$ROOT"

if [[ -z "$SOURCE" ]]; then
  SOURCE="$(git rev-parse --abbrev-ref HEAD)"
fi

case "$SOURCE" in
  main | master | develop | trunk | site-preview | site-dev | HEAD)
    echo "preview-stack: refuse to stack '$SOURCE' (default or preview branch)" >&2
    exit 1
    ;;
esac

MAIN_WORKTREE="$(git worktree list --porcelain | awk '/^worktree / { print $2; exit }')"
if [[ -z "$MAIN_WORKTREE" ]]; then
  echo "preview-stack: cannot resolve main worktree" >&2
  exit 1
fi

PREVIEW_TREE="${PREVIEW_TREE:-$(dirname "$MAIN_WORKTREE")/$(basename "$MAIN_WORKTREE")--preview}"
PREVIEW_BRANCH="site-preview"

git fetch origin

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
  git worktree add "$PREVIEW_TREE" -b site-preview origin/main
}

ensure_preview_tree

git -C "$PREVIEW_TREE" fetch origin
HERE="$(git -C "$PREVIEW_TREE" rev-parse --abbrev-ref HEAD)"
if [[ "$HERE" == "site-dev" ]]; then
  git -C "$PREVIEW_TREE" branch -m site-preview
  HERE="site-preview"
fi
if [[ "$HERE" != "$PREVIEW_BRANCH" ]]; then
  git -C "$PREVIEW_TREE" switch "$PREVIEW_BRANCH"
fi

git -C "$PREVIEW_TREE" merge --ff-only origin/main >/dev/null 2>&1 || git -C "$PREVIEW_TREE" merge origin/main

set +e
git -C "$PREVIEW_TREE" merge --no-ff "$SOURCE" -m "Stack $SOURCE onto site-preview for local Hugo."
merge_status=$?
set -e
if [[ "$merge_status" -ne 0 ]]; then
  unmerged="$(git -C "$PREVIEW_TREE" diff --name-only --diff-filter=U)"
  if [[ "$unmerged" == "static/calendar/publish-calendar.json" ]]; then
    go tool task -d "$PREVIEW_TREE" calendar
    git -C "$PREVIEW_TREE" add -- static/calendar/publish-calendar.json
    git -C "$PREVIEW_TREE" commit -m "Stack $SOURCE onto site-preview for local Hugo."
  else
    echo "preview-stack: merge conflict in $PREVIEW_TREE:" >&2
    echo "$unmerged" >&2
    echo "preview-stack: leave the feat worktree untouched; resolve in the preview tree" >&2
    exit 1
  fi
else
  go tool task -d "$PREVIEW_TREE" calendar
  if ! git -C "$PREVIEW_TREE" diff --quiet -- static/calendar/publish-calendar.json; then
    git -C "$PREVIEW_TREE" add -- static/calendar/publish-calendar.json
    git -C "$PREVIEW_TREE" commit -m "Refresh publish calendar after stacking ${SOURCE} into site-preview."
  fi
fi

if [[ "${SKIP_PUSH:-}" == "1" ]]; then
  echo "preview-stack: SKIP_PUSH=1; stacked $SOURCE in $PREVIEW_TREE (not pushed)"
  exit 0
fi

git -C "$PREVIEW_TREE" push -u origin "$PREVIEW_BRANCH"
echo "preview-stack: stacked $SOURCE onto $PREVIEW_BRANCH in $PREVIEW_TREE and pushed"
