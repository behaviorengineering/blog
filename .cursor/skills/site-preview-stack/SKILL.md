---
name: site-preview-stack
description: >-
  Merges the current feat branch into sibling worktree ../<repo>--preview on
  branch site-preview, regenerates the publish calendar, and pushes site-preview
  so local Hugo can stack unpublished PRs. After the merge, repairs host
  go.mod checksum mismatches by bumping to a newer tag (never rewriting the
  same version in go.sum) and tidies go.mod/go.sum merge conflicts. Use after
  content or calendar changes on a feat branch, or when the operator says
  preview this, stack preview, site-preview, site-dev, or site--preview.
---

# Site preview stack

**Moral:** Author on feat worktrees. Local `/calendar/` and Hugo follow the clone that is serving. Stack unpublished work onto **`site-preview`** in **`../<repo>--preview`**. **`main`** stays GitHub Pages publish.

## When to load

Load after a content or calendar change on a feat branch that MUST appear on the local preview site, or when the operator names **preview this**, **stack preview**, **site-preview**, **site-dev**, or **site--preview**.

## Core constraints

**CONSTRAINT:** Preview updates MUST run in the sibling worktree **`../<primary-clone-name>--preview`** on branch **`site-preview`**. MUST NOT check out the feat branch in that tree. MUST merge the feat branch while staying on **`site-preview`**.

- Enforcement: `git -C <preview-tree> rev-parse --abbrev-ref HEAD` is `site-preview`; `git worktree list` still shows the feat worktree on its feat branch
- Violation: STOP, switch the preview tree back to `site-preview`; restore the feat worktree checkout

CORRECT:
```text
From site--classroom-blind-spot on feat/classroom-blind-spot
→ go tool task preview-stack
→ site--preview stays on site-preview; feat worktree unchanged
```

PROHIBITED:
```text
git -C ../site--preview checkout feat/classroom-blind-spot
```

**CONSTRAINT:** MUST NOT treat **`site-preview`** (or legacy **`site-dev`**) as the publish branch. MUST NOT merge **`site-preview`** into **`main`**. MUST NOT `git push` **`main`** from this skill.

- Enforcement: Push ref is `site-preview` only; HEAD of the authoring worktree is still the feat branch
- Violation: STOP, do not push `main`; report the ref that would have been pushed

CORRECT:
```text
git -C ../site--preview push -u origin site-preview
```

PROHIBITED:
```text
git push origin main
git checkout main && git merge site-preview
```

**CONSTRAINT:** Agents MUST run the host runner, not invent a second merge sequence.

- MUST: from the feat worktree, `go tool task preview-stack` (optional `BRANCH=<feat-branch>`)
- MUST NOT: `git checkout` in the primary clone to perform the stack
- Enforcement: Command log contains `go tool task preview-stack` or `scripts/preview-stack.sh`
- Violation: STOP, run `go tool task preview-stack` from the feat tree, re-verify

CORRECT:
```bash
cd /path/to/site--classroom-blind-spot
go tool task preview-stack
```

PROHIBITED:
```text
git checkout site-preview in the primary clone, then merge
```

**CONSTRAINT:** MUST NOT restart **`go tool task serve`** or kill Hugo unless the operator asked. After a successful stack, report that `/calendar/` updates only if Hugo is already running from the preview tree.

- Enforcement: No `task serve`, `serve-cleanup`, or `pkill hugo` in this skill's command log unless the operator quoted a restart request
- Violation: STOP, do not restart serve; report the preview tree path

**CONSTRAINT:** After stacking, the runner MUST `GOPROXY=direct go build` for the host (`./cmd/...`) and for linked serve providers (`providers/content-pipelines-mcp`, `providers/content-pipelines`). On `checksum mismatch`, it MUST `go get` a **newer** listed version of that module and `go mod tidy`. MUST commit `go.mod`/`go.sum` only when that directory is the **site-preview** git root. MUST NOT commit into another repository (symlinked MCP or content-pipelines). MUST NOT delete or replace the `go.sum` line for the **same** version. MUST NOT set `GOSUMDB=off`.

- Enforcement: Script `repair_serve_modules`; if `go list -m -versions` latest equals the mismatched version, the runner exits 1
- Violation: STOP, do not rewrite that version's checksum; report the module, tag, and which git root would have been committed

CORRECT:
```text
MCP go.sum operatorconfig@v0.1.1 mismatches
→ go get operatorconfig@v0.1.3 in providers/content-pipelines-mcp
→ do not git commit in the MCP clone
```

PROHIBITED:
```text
git -C providers/content-pipelines-mcp commit go.mod on feat/generate-preflight
Drop the v0.1.1 go.sum line and accept the retagged zip
```

## Stack gate (before the runner)

Complete this gate in working memory. MUST NOT run the runner until the gate is complete.

```text
Candidate: [current branch]
Default or preview branch (main, master, develop, trunk, site-preview, site-dev): YES: [quote HEAD] / NO
Operator said skip preview: YES: [quote] / NO
This session changed content/ or publish-calendar.json, or operator asked to preview: YES: [quote] / NO
Decision: RUN | SKIP
```

If default or preview branch is YES → Decision is SKIP.

If operator said skip preview is YES → Decision is SKIP.

If the session-change line is NO → Decision is SKIP.

If Decision is RUN → run **Steps**.

If Decision is SKIP → MUST NOT merge or push **`site-preview`**.

CORRECT:
```text
Candidate: feat/classroom-blind-spot
Default or preview: NO
Skip preview: NO
Changed content/index.md explore URLs: YES
Decision: RUN
```

PROHIBITED:
```text
Always merge every branch into site-preview, including main
```

## Steps

1. **Gate** — complete **Stack gate**. Fail closed on SKIP.
2. **Run** — from the feat worktree: `go tool task preview-stack`. The script fetches, ensures `../<repo>--preview` on `site-preview` (renames legacy `site-dev` if needed), merges `origin/main`, merges the feat branch, auto-resolves only calendar JSON and host `go.mod`/`go.sum` conflicts (tidy), runs `go tool task calendar`, repairs host and linked serve-provider module checksums, and pushes `origin site-preview` unless `SKIP_PUSH=1`.
3. **Pass** — `git -C <preview-tree> rev-parse --abbrev-ref HEAD` is `site-preview`. Feat worktree HEAD is unchanged. Preview `static/calendar/publish-calendar.json` contains the stacked bundle when the feat branch added one. Host `go build ./cmd/...` exits 0. Linked MCP and content-pipelines builds exit 0 (their `go.mod` may be dirty in those other clones and uncommitted).
4. **Serve note** — if Hugo is not running in the preview tree, say so. MUST NOT start it unless the operator asked.

On merge conflict: STOP. Leave the feat worktree untouched. MUST NOT `git reset --hard` the feat branch. Report conflicted paths in the preview tree.

## Pre-completion checklist

- [ ] **Gate ran:** Decision is RUN or SKIP with quoted evidence
      Method: Read the gate block in the turn
      Pass: SKIP has a quoted skip or default-branch reason; RUN quotes a content/calendar change or preview ask
      Fail: STOP, complete the gate
- [ ] **Preview HEAD:** `site-preview` in the preview worktree
      Method: `git -C <preview-tree> rev-parse --abbrev-ref HEAD`
      Pass: `site-preview`
      Fail: STOP, switch back to `site-preview`
- [ ] **Feat isolation:** Authoring worktree still on the feat branch
      Method: `git rev-parse --abbrev-ref HEAD` in the feat tree
      Pass: Same feat name as before the runner
      Fail: STOP, restore that checkout
- [ ] **No main push:** Push was `site-preview` or `SKIP_PUSH=1`
      Method: Command log
      Pass: No `git push` of `main`
      Fail: STOP, report
- [ ] **Serve builds:** Host `go build ./cmd/...` and linked MCP / content-pipelines builds exit 0 after any checksum bump
      Method: `GOPROXY=direct go -C <preview-tree> build ./cmd/...` plus `go build -C providers/content-pipelines-mcp ./cmd/content-pipelines-mcp` and `go build -C providers/content-pipelines ./cmd/...` when those go.mod files exist
      Pass: those builds exit 0
      Fail: STOP, do not claim the stack is serve-ready
