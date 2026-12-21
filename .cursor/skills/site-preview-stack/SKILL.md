---
name: site-preview-stack
description: >-
  Merges the current feat branch into sibling worktree ../<repo>--preview on
  branch site-preview, regenerates the publish calendar, and pushes site-preview
  so local Hugo can stack unpublished PRs.   After a feat-branch git commit that
  includes content/ or the publish calendar, stack in the same turn without
  asking. After feat-branch content or calendar edits that the operator is
  meant to see on local Hugo, commit those paths first if they are still
  uncommitted, then stack in the same turn. Reset points site-preview at origin/main (or origin/master) with
  force-with-lease and does not stack feat work. After a stack merge, repairs
  host go.mod checksum mismatches by bumping to a newer tag (never rewriting the
  same version in go.sum) and tidies go.mod/go.sum merge conflicts. Use after a
  feat content commit, after content or calendar changes on a feat branch, or
  when the operator says preview this, stack preview, site-preview, site-dev,
  site--preview, reset preview, preview reset, preview-reset, or sync
  site-preview from main.
---

# Site preview stack

**Moral:** Author unpublished calendar work on **one** feat worktree (currently **`../site--unpublished-calendar`** on **`feat/unpublished-calendar`**). Local `/calendar/` and Hugo follow the clone that is serving. Stack that one branch onto **`site-preview`** in **`../<repo>--preview`**. Reset **`site-preview`** onto **`origin/main`** when the operator wants a clean publish baseline. **`main`** stays GitHub Pages publish. MUST NOT add a sibling feat worktree per episode title while that unpublished queue is still open.

## When to load

Load after a successful feat-branch `git commit` that includes **`content/`** or **`static/calendar/publish-calendar.json`**, after a content or calendar change on a feat branch that MUST appear on the local preview site (including uncommitted edits), when the operator cannot see the preview or asks to update **`site-preview`** with all changes, or when the operator names **preview this**, **stack preview**, **site-preview**, **site-dev**, **site--preview**, **reset preview**, **preview reset**, **preview-reset**, or **sync site-preview from main**.

## Core constraints

**CONSTRAINT:** Preview updates MUST run in the sibling worktree **`../<primary-clone-name>--preview`** on branch **`site-preview`**. MUST NOT check out the feat branch or **`main`** / **`master`** in that tree. MUST merge the feat branch, or reset onto **`origin/main`**, while staying on **`site-preview`**.

- Enforcement: `git -C <preview-tree> rev-parse --abbrev-ref HEAD` is `site-preview`; `git worktree list` still shows the feat worktree on its feat branch
- Violation: STOP, switch the preview tree back to `site-preview`; restore the feat worktree checkout

CORRECT:
```text
From site--classroom-blind-spot on feat/classroom-blind-spot
→ go tool task preview-stack
→ site--preview stays on site-preview; feat worktree unchanged

From any clone
→ go tool task preview-reset
→ site--preview stays on site-preview; tree matches origin/main
```

PROHIBITED:
```text
git -C ../site--preview checkout feat/classroom-blind-spot
git -C ../site--preview checkout main
```

**CONSTRAINT:** After a successful `git commit` on a feat branch whose commit includes **`content/`** or **`static/calendar/publish-calendar.json`**, MUST complete **After git commit**, then run **Stack steps** in the same turn when that gate is STACK. MUST NOT ask to stack. MUST NOT ask to push **`origin site-preview`**. Pack human-interaction still treats merge, publish, delete, send, spend, and `git push` of **`main`** as ask-first; the feat-branch commit needed to stack, and the **`site-preview`** push from this runner, are not that ask.

**CONSTRAINT:** After feat-branch edits to **`content/`** or **`static/calendar/publish-calendar.json`** that the operator is meant to see on local Hugo, MUST complete **After content edit**. If that gate is COMMIT_THEN_STACK, MUST `git commit` those paths on the feat branch in this turn, then run **Stack steps**. MUST NOT leave those edits uncommitted in the feat worktree while **`../<repo>--preview`** still serves an older SHA. MUST NOT treat a Hugo server in the feat worktree as a substitute for stacking. MUST NOT wait for "preview this", a later commit ask, or end-of-session cleanup.

- Enforcement: feat `git status` is clean for those paths before `preview-stack`; command log contains the feat commit then `go tool task preview-stack` or `scripts/preview-stack.sh`; user-facing reply does not send the operator to feat Hugo instead of the preview tree
- Violation: STOP, commit the paths on the feat branch, run `go tool task preview-stack`, delete any question about stacking

CORRECT:
```text
title, Explore further, and index.es.md still uncommitted on feat/mind-constructs-the-now
→ git commit those paths on the feat branch
→ go tool task preview-stack
→ site--preview picks up the merge
```

PROHIBITED:
```text
those files sit uncommitted in the feat tree
→ tell the operator to look at feat Hugo :1414
→ site--preview still on the first publish SHA
```

**CONSTRAINT:** MUST NOT author by checking out the feat branch inside **`../<repo>--preview`**. Author on the feat sibling, then stack. Working on **`site-preview`** directly is only when the operator explicitly overrides this after a stack still failed.

- Enforcement: `git show --name-only --pretty='' HEAD` lists those paths; command log contains `go tool task preview-stack` or `scripts/preview-stack.sh`; user-facing reply has no question about stacking or pushing `site-preview`
- Violation: STOP, run `go tool task preview-stack`, delete the question

CORRECT:
```text
feat/spin-is-leadership commit includes content/cognitive-memetics/raymond/...
→ go tool task preview-stack
→ report that site-preview was stacked
```

PROHIBITED:
```text
feat content commit succeeded
→ ask: want me to stack onto site-preview?
```

**CONSTRAINT:** MUST NOT treat **`site-preview`** (or legacy **`site-dev`**) as the publish branch. MUST NOT merge **`site-preview`** into **`main`**. MUST NOT `git push` **`main`**. MUST NOT force-push **`main`**.

- Enforcement: Push ref is `site-preview` only
- Violation: STOP, do not push `main`; report the ref that would have been pushed

CORRECT:
```text
git -C ../site--preview push -u origin site-preview
git -C ../site--preview push --force-with-lease origin site-preview
```

PROHIBITED:
```text
git push origin main
git push --force origin main
git checkout main && git merge site-preview
```

**CONSTRAINT:** Agents MUST run the host runner for the job, not invent a second git sequence.

- MUST: stack from the feat worktree with `go tool task preview-stack` (optional `BRANCH=<feat-branch>`)
- MUST: reset with `go tool task preview-reset`
- MUST NOT: `git checkout` in the primary clone to perform the stack or reset
- Enforcement: Command log contains `go tool task preview-stack` or `scripts/preview-stack.sh` for STACK; `go tool task preview-reset` or `scripts/preview-reset.sh` for RESET
- Violation: STOP, run the matching host runner, re-verify

CORRECT:
```bash
cd /path/to/site--classroom-blind-spot
go tool task preview-stack

go tool task preview-reset
```

PROHIBITED:
```text
git checkout site-preview in the primary clone, then merge
git -C ../site--preview checkout main
```

**CONSTRAINT:** MUST NOT restart **`go tool task serve`** or kill Hugo unless the operator asked. After a successful stack or reset, report that `/calendar/` updates only if Hugo is already running from the preview tree.

- Enforcement: No `task serve`, `serve-cleanup`, or `pkill hugo` in this skill's command log unless the operator quoted a restart request
- Violation: STOP, do not restart serve; report the preview tree path

**CONSTRAINT:** After stacking, the runner MUST `GOPROXY=direct go build` for the host (`./cmd/...`) and for linked serve providers (`providers/content-pipelines-mcp`, `providers/content-pipelines`). On `checksum mismatch`, it MUST `go get` a **newer** listed version of that module and `go mod tidy`. MUST commit `go.mod`/`go.sum` only when that directory is the **site-preview** git root. MUST NOT commit into another repository (symlinked MCP or content-pipelines). MUST NOT delete or replace the `go.sum` line for the **same** version. MUST NOT set `GOSUMDB=off`. Reset MUST NOT run those builds or calendar regen (the tree MUST match **`origin/main`**).

- Enforcement: Script `repair_serve_modules` on STACK only; RESET command log has no `go tool task calendar` and no `go build`
- Violation: STOP, do not rewrite that version's checksum; report the module, tag, and which git root would have been committed. On RESET, do not create unique calendar or module commits

CORRECT:
```text
MCP go.sum operatorconfig@v0.1.1 mismatches after stack
→ go get operatorconfig@v0.1.3 in providers/content-pipelines-mcp
→ do not git commit in the MCP clone

preview-reset
→ git reset --hard origin/main on site-preview; no calendar commit
```

PROHIBITED:
```text
git -C providers/content-pipelines-mcp commit go.mod on feat/generate-preflight
Drop the v0.1.1 go.sum line and accept the retagged zip
go tool task calendar after preview-reset
```

## Job gate (before any runner)

Complete this gate in working memory. MUST NOT run a runner until the gate is complete.

```text
Candidate: [operator quote or current branch]
Operator asked to reset, replace, or sync site-preview from main or master: YES: [quote] / NO
Operator asked to stack unpublished feat work, this session changed content/ or publish-calendar.json on a feat branch, or this turn committed those paths on a feat branch: YES: [quote] / NO
Decision: RESET | STACK | SKIP
```

If the reset line is YES → Decision is RESET.

If the reset line is NO and the stack line is YES → complete **Stack gate** (it may still SKIP).

If both lines are NO → Decision is SKIP.

If Decision is RESET → run **Reset steps**. MUST NOT run `preview-stack`.

If Decision is STACK → complete **After content edit** when those paths are still dirty on the feat branch; then complete **Stack gate**.

If Decision is SKIP → MUST NOT merge, reset, or push **`site-preview`**.

CORRECT:
```text
Candidate: sync site-preview from main
Reset ask: YES: "sync site-preview from main"
Stack ask: NO
Decision: RESET
```

PROHIBITED:
```text
Always merge every branch into site-preview, including main
git checkout main in the preview tree to "replace" site-preview
```

## Stack gate (only when Job gate is STACK)

Complete this gate in working memory. MUST NOT run `preview-stack` until the gate is complete.

```text
Candidate: [current branch]
Default or preview branch (main, master, develop, trunk, site-preview, site-dev): YES: [quote HEAD] / NO
Operator said skip preview: YES: [quote] / NO
This session changed content/ or publish-calendar.json, this turn committed those paths, or operator asked to preview: YES: [quote] / NO
Decision: RUN | SKIP
```

If default or preview branch is YES → Decision is SKIP.

If operator said skip preview is YES → Decision is SKIP.

If the session-change line is NO → Decision is SKIP.

If Decision is RUN → run **Stack steps**.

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
preview-stack while HEAD is main
```

## After content edit (same turn)

Complete this gate when this session edited **`content/`** or **`static/calendar/publish-calendar.json`** on a feat branch and **`site-preview`** does not yet contain those bytes. MUST NOT run `preview-stack` until dirty paths are committed or this gate is SKIP.

```text
Candidate: [paths]
Feat branch (not main, master, develop, trunk, site-preview, site-dev): YES: [HEAD] / NO
Uncommitted content/ or publish-calendar.json, or operator cannot see preview / asked to update site-preview with all changes: YES: [quote] / NO
Operator said skip preview: YES: [quote] / NO
Decision: COMMIT_THEN_STACK | SKIP
```

If the feat line is NO → Decision is SKIP.

If the skip-preview line is YES → Decision is SKIP.

If the uncommitted-or-cannot-see line is NO → Decision is SKIP.

If Decision is COMMIT_THEN_STACK → `git commit` those paths on the feat branch in this turn; Job gate is STACK; complete **After git commit**; MUST NOT ask.

If Decision is SKIP → MUST NOT commit only to stack, and MUST NOT run `preview-stack` for this edit.

CORRECT:
```text
Candidate: index.md, index.es.md, linkedin.txt
Feat branch: YES: feat/mind-constructs-the-now
Uncommitted: YES: git status shows those paths
Skip preview: NO
Decision: COMMIT_THEN_STACK
```

PROHIBITED:
```text
those files sit uncommitted
→ skip commit because the operator did not say "commit"
→ site-preview stays stale
```

## After git commit (same turn)

Complete this gate when `git commit` succeeded in this turn. MUST NOT run `preview-stack` for that commit until the gate is complete.

```text
Candidate: [commit SHA]
Feat branch (not main, master, develop, trunk, site-preview, site-dev): YES: [HEAD] / NO
Commit includes content/ or static/calendar/publish-calendar.json: YES: [path] / NO
Operator said skip preview: YES: [quote] / NO
Decision: STACK | SKIP
```

If the feat line is NO → Decision is SKIP.

If the skip-preview line is YES → Decision is SKIP.

If the commit-includes line is NO → Decision is SKIP.

If Decision is STACK → Job gate is STACK; complete **Stack gate**; MUST NOT ask.

If Decision is SKIP → MUST NOT run `preview-stack` for this commit.

CORRECT:
```text
Candidate: dca5fe369f
Feat branch: YES: feat/spin-is-leadership
Commit includes: YES: content/cognitive-memetics/raymond/2026-12-25-spin-is-leadership/index.md
Skip preview: NO
Decision: STACK
```

PROHIBITED:
```text
feat content commit succeeded
→ wait for the operator to name preview-stack
```

## Reset steps

1. **Gate** — Job gate Decision is RESET.
2. **Run** — `go tool task preview-reset`. The script fetches, ensures `../<repo>--preview` on `site-preview` (renames legacy `site-dev` if needed), refuses when that tree has staged or unstaged tracked changes, `git reset --hard origin/main` (or `origin/master` when `origin/main` is absent), updates submodules, and `git push --force-with-lease origin site-preview` unless `SKIP_PUSH=1`.
3. **Pass** — `git -C <preview-tree> rev-parse --abbrev-ref HEAD` is `site-preview`. That SHA equals `origin/main` (or `origin/master`). Feat or primary worktree HEAD is unchanged.
4. **Serve note** — if Hugo is not running in the preview tree, say so. MUST NOT start it unless the operator asked.

MUST NOT `git reset --hard` the feat branch or **`main`**. MUST NOT run calendar after reset.

## Stack steps

1. **Gate** — Job gate Decision is STACK, and Stack gate Decision is RUN.
2. **Commit if dirty** — IF feat `git status` still lists **`content/`** or **`static/calendar/publish-calendar.json`** → complete **After content edit** and commit those paths on the feat branch before the runner. MUST NOT merge a feat branch whose working tree still holds the bytes the operator needs to see.
3. **Run** — from the feat worktree: `go tool task preview-stack`. The script fetches, ensures `../<repo>--preview` on `site-preview` (renames legacy `site-dev` if needed), merges `origin/main`, merges the feat branch, auto-resolves only calendar JSON and host `go.mod`/`go.sum` conflicts (tidy), runs `go tool task calendar`, repairs host and linked serve-provider module checksums, and pushes `origin site-preview` unless `SKIP_PUSH=1`.
4. **Pass** — `git -C <preview-tree> rev-parse --abbrev-ref HEAD` is `site-preview`. Feat worktree HEAD is unchanged. Preview `static/calendar/publish-calendar.json` contains the stacked bundle when the feat branch added one. Host `go build ./cmd/...` exits 0. Linked MCP and content-pipelines builds exit 0 (their `go.mod` may be dirty in those other clones and uncommitted).
5. **Serve note** — if Hugo is not running in the preview tree, say so. MUST NOT start it unless the operator asked.

On merge conflict: STOP. Leave the feat worktree untouched. MUST NOT `git reset --hard` the feat branch. Report conflicted paths in the preview tree.

## Pre-completion checklist

- [ ] **Job gate ran:** Decision is RESET, STACK, or SKIP with quoted evidence
      Method: Read the gate block in the turn
      Pass: RESET quotes a reset/replace/sync-from-main ask; STACK continues to Stack gate; SKIP has a quoted skip or neither-job reason
      Fail: STOP, complete the gate
- [ ] **Stack gate ran when STACK:** Decision is RUN or SKIP with quoted evidence
      Method: Read the Stack gate block when Job is STACK
      Pass: SKIP has a quoted skip or default-branch reason; RUN quotes a content/calendar change, a feat content commit, or a preview ask
      Fail: STOP, complete the Stack gate, or skip it when Job is not STACK
- [ ] **After-content-edit gate:** When this session edited `content/` or the publish calendar on a feat branch and those bytes are not on site-preview, After content edit Decision is COMMIT_THEN_STACK or SKIP with quoted evidence
      Method: Read the After content edit block; `git status` in the feat tree
      Pass: COMMIT_THEN_STACK quotes dirty paths or a cannot-see-preview ask, then those paths are committed; SKIP quotes default-branch, skip-preview, or already-stacked bytes; or this turn had no such edits
      Fail: STOP, complete After content edit, commit if needed, then stack
- [ ] **After-commit gate:** When this turn ran `git commit`, After git commit Decision is STACK or SKIP with quoted evidence
      Method: Read the After git commit block when a commit succeeded this turn
      Pass: STACK quotes a feat HEAD and a `content/` or calendar path; SKIP quotes default-branch, skip-preview, or a commit without those paths; or this turn did not commit
      Fail: STOP, complete the After git commit gate
- [ ] **Preview HEAD:** `site-preview` in the preview worktree
      Method: `git -C <preview-tree> rev-parse --abbrev-ref HEAD`
      Pass: `site-preview`
      Fail: STOP, switch back to `site-preview`
- [ ] **Reset match:** After RESET, preview SHA equals `origin/main` or `origin/master`
      Method: `git -C <preview-tree> rev-parse HEAD` vs `origin/main`
      Pass: equal SHAs, or this turn was not RESET
      Fail: STOP, re-run `preview-reset` or report
- [ ] **Feat isolation:** Authoring worktree still on the feat branch when a feat tree existed
      Method: `git rev-parse --abbrev-ref HEAD` in the feat tree
      Pass: Same feat name as before the runner, or no feat tree this turn
      Fail: STOP, restore that checkout
- [ ] **No main push:** Push was `site-preview`, `SKIP_PUSH=1`, or RESET force-with-lease of `site-preview`
      Method: Command log
      Pass: No `git push` of `main`
      Fail: STOP, report
- [ ] **No stack ask:** When Job is STACK and Stack gate is RUN, this turn did not ask to stack or to push `site-preview`
      Method: User-facing reply
      Pass: No question about stacking or pushing `site-preview`, or this turn was RESET / SKIP
      Fail: STOP, run `preview-stack`, delete the question
- [ ] **Serve builds (STACK only):** Host `go build ./cmd/...` and linked MCP / content-pipelines builds exit 0 after any checksum bump
      Method: `GOPROXY=direct go -C <preview-tree> build ./cmd/...` plus `go build -C providers/content-pipelines-mcp ./cmd/content-pipelines-mcp` and `go build -C providers/content-pipelines ./cmd/...` when those go.mod files exist
      Pass: those builds exit 0, or this turn was RESET / SKIP
      Fail: STOP, do not claim the stack is serve-ready
