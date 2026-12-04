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

# Bump to a newer module version when origin rewrote a tag. NEVER rewrite go.sum for the same version.
# Commit go.mod/go.sum only when $dir is the site-preview worktree. Linked provider repos are other git roots.
repair_go_module_dir() {
  local dir="$1"
  local pkgs="$2"
  local preview_top dir_top log line mod badver latest attempt
  if [[ ! -f "$dir/go.mod" ]]; then
    return 0
  fi
  preview_top="$(git -C "$PREVIEW_TREE" rev-parse --show-toplevel)"
  dir_top="$(git -C "$dir" rev-parse --show-toplevel 2>/dev/null || true)"
  log="$(mktemp)"
  for attempt in 1 2 3; do
    if GOPROXY=direct go -C "$dir" build "$pkgs" >"$log" 2>&1; then
      rm -f "$log"
      if git -C "$dir" diff --quiet -- go.mod go.sum 2>/dev/null; then
        return 0
      fi
      if [[ "$dir_top" == "$preview_top" ]]; then
        git -C "$dir" add -- go.mod go.sum
        git -C "$dir" commit -m "Bump host modules so site-preview checksums match origin."
      else
        echo "preview-stack: repaired modules in $dir (other git repo $dir_top; not committed)"
      fi
      return 0
    fi
    if ! grep -q 'checksum mismatch' "$log"; then
      echo "preview-stack: go build $pkgs failed in $dir" >&2
      cat "$log" >&2
      rm -f "$log"
      return 1
    fi
    line="$(grep -E 'checksum mismatch' "$log" | head -1)"
    mod="$(sed -n 's/.*verifying \([^@[:space:]]*\)@\([^:[:space:]]*\).*/\1/p' <<<"$line")"
    badver="$(sed -n 's/.*verifying \([^@[:space:]]*\)@\([^:[:space:]]*\).*/\2/p' <<<"$line")"
    if [[ -z "$mod" || -z "$badver" ]]; then
      echo "preview-stack: checksum mismatch but could not parse module from: $line" >&2
      rm -f "$log"
      return 1
    fi
    latest="$(GOPROXY=direct go list -m -versions "$mod" | awk '{ print $NF }')"
    if [[ -z "$latest" || "$latest" == "$badver" ]]; then
      echo "preview-stack: refuse to rewrite go.sum for $mod@$badver (no newer tag than $latest)" >&2
      rm -f "$log"
      return 1
    fi
    echo "preview-stack: $mod@$badver checksum mismatch in $dir; bumping to $latest"
    GOPROXY=direct go -C "$dir" get "$mod@$latest"
    GOPROXY=direct go -C "$dir" mod tidy
  done
  echo "preview-stack: still failing go build after module bumps in $dir" >&2
  cat "$log" >&2
  rm -f "$log"
  return 1
}

repair_serve_modules() {
  local preview="$1"
  repair_go_module_dir "$preview" "./cmd/..."
  repair_go_module_dir "$preview/providers/content-pipelines-mcp" "./cmd/content-pipelines-mcp"
  # ./cmd is a directory; go build ./cmd writes a binary named cmd and fails.
  repair_go_module_dir "$preview/providers/content-pipelines" "./cmd/..."
}

resolve_auto_conflicts() {
  local tree="$1"
  local unmerged f
  unmerged="$(git -C "$tree" diff --name-only --diff-filter=U)"
  if [[ -z "$unmerged" ]]; then
    return 0
  fi
  while IFS= read -r f; do
    [[ -z "$f" ]] && continue
    case "$f" in
      static/calendar/publish-calendar.json | go.mod | go.sum) ;;
      *)
        echo "preview-stack: merge conflict in $tree:" >&2
        echo "$unmerged" >&2
        echo "preview-stack: leave the feat worktree untouched; resolve in the preview tree" >&2
        return 1
        ;;
    esac
  done <<<"$unmerged"
  if grep -qx 'static/calendar/publish-calendar.json' <<<"$unmerged"; then
    go tool task -d "$tree" calendar
    git -C "$tree" add -- static/calendar/publish-calendar.json
  fi
  if grep -Eqx 'go\.mod|go\.sum' <<<"$unmerged"; then
    git -C "$tree" checkout --ours -- go.mod go.sum
    GOPROXY=direct go -C "$tree" mod tidy
    git -C "$tree" add -- go.mod go.sum
  fi
  git -C "$tree" commit -m "Stack $SOURCE onto site-preview for local Hugo."
}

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
  resolve_auto_conflicts "$PREVIEW_TREE"
else
  go tool task -d "$PREVIEW_TREE" calendar
  if ! git -C "$PREVIEW_TREE" diff --quiet -- static/calendar/publish-calendar.json; then
    git -C "$PREVIEW_TREE" add -- static/calendar/publish-calendar.json
    git -C "$PREVIEW_TREE" commit -m "Refresh publish calendar after stacking ${SOURCE} into site-preview."
  fi
fi

repair_serve_modules "$PREVIEW_TREE"

if [[ "${SKIP_PUSH:-}" == "1" ]]; then
  echo "preview-stack: SKIP_PUSH=1; stacked $SOURCE in $PREVIEW_TREE (not pushed)"
  exit 0
fi

git -C "$PREVIEW_TREE" push -u origin "$PREVIEW_BRANCH"
echo "preview-stack: stacked $SOURCE onto $PREVIEW_BRANCH in $PREVIEW_TREE and pushed"
