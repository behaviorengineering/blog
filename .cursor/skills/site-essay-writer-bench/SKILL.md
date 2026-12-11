---
name: site-essay-writer-bench
description: >-
  Presents pipelines essays bench writers results as a Cursor canvas: hook lock
  vs middle fail, writer pills, hook attempts, and fail callouts. Loads when the
  operator asks to present the bench, bench canvas, bench history, visualize
  writer bench, show bench results, or essay writer bench, and ALWAYS after a
  live writers (or other tmp/bench) run in the same turn. Reads
  data/essay-writer-bench-competitions.yaml for the historical list and changelog;
  extracts writers from suite JSON and per-lane run.ndjson; does not rerun the
  bench or edit content pipelines.
---

# Essay writer bench canvas

**Moral:** The deliverable is a Cursor canvas beside the chat, not an ndjson dump or a markdown results table. Scores and prose come from disk only. Writer scores are comparable only inside one **pipeline competition** (same setup that would change generation or gates). A pipeline change starts a new competition and MUST be recorded in `notes/essay-writer-bench.md`, not merged into an old leaderboard.

## When to load

Load when the operator names **present the bench**, **bench canvas**, **bench history**, **visualize writer bench**, **show bench results**, or **essay writer bench**, and ALWAYS in the same turn after a live `pipelines essays bench writers` (or polish, translation, or sayings) run that wrote `tmp/bench/`. A chat-only scorecard is not a finished bench.

**Catalog:** [`data/essay-writer-bench-competitions.yaml`](../../../data/essay-writer-bench-competitions.yaml) is the historical competition index (newest first in canvases). **Narrative:** [`notes/essay-writer-bench.md`](../../../notes/essay-writer-bench.md). Operator command: `providers/content-pipelines` `pipelines essays bench writers` (see `providers/content-pipelines/docs/testing/benches.md`, including **Polypus environment (live lanes)** when rerunning).

## Core constraints

**CONSTRAINT:** MUST Read `~/.cursor/skills-cursor/.kits/cursor-pages/canvas/SKILL.md` and `~/.cursor/skills-cursor/canvas/sdk/index.d.ts` before writing or editing any `.canvas.tsx` for this workflow.

- Enforcement: Canvas write is the last step; prior Read calls are named in the agent log
- Violation: STOP, Read both, fix imports and props, re-write the canvas

**CONSTRAINT:** MUST write exactly one `.canvas.tsx` under `~/.cursor/projects/<workspace>/canvases/<slug>.canvas.tsx`. MUST import only from `cursor/canvas` (including `useState`, `BarChart`, `Table`, `Pill`, `Callout`, `Stat`). MUST embed all bench data inline. MUST NOT use `fetch`, relative imports, or npm packages.

- Enforcement: File path and import grep on the canvas file
- Violation: STOP, rewrite the canvas per the canvas skill

**CONSTRAINT:** MUST NOT invent hook scores, titles, hook text, middle text, or fail reasons. MUST NOT present the bench as the primary deliverable in a chat markdown table when this skill loaded this turn.

- Enforcement: Every number and quoted string traces to suite JSON, `lane.json`, `run.ndjson`, or `lane.Error` / suite `error`
- Violation: STOP, re-extract; chat reply is a markdown link to the canvas only (short intro, no table)

**CONSTRAINT:** MUST treat **thinking** and **turbo** as separate knobs. MUST read `thinking: true|false` from the lane `config-overlay.yaml` entry for that lane's provider. MUST NOT infer thinking from `turbo` in the model id alone.

- Enforcement: Canvas "Thinking" column matches overlay yaml for that provider key
- Violation: STOP, fix labels in the canvas data

**CONSTRAINT:** MUST NOT use the em dash character (U+2014) in the canvas file or in the chat reply for this workflow.

- Enforcement: Grep U+2014 in written outputs
- Violation: STOP, replace with comma, semicolon, colon, or parentheses

**CONSTRAINT:** MUST fail closed when a required path is missing. MUST name the missing path and MUST NOT write an empty or placeholder canvas.

- Enforcement: `os.ReadFile` or Read tool failure on suite JSON or lane `run.ndjson`
- Violation: STOP, report missing paths; ask the operator to name the suite file or re-run the bench

**CONSTRAINT:** MUST NOT plot writers from different pipeline competitions on one hook-score `BarChart` or one ranked comparison table. MUST NOT call a cross-competition mix a single bake-off. MUST NOT add a writer to a competition's `writers` list, Stats row, or chart because the operator asked to see them "side by side" or "on the Nth."

- Enforcement: Lane-membership gate (below) YES for every writer on that competition
- Violation: STOP, remove the borrowed lane; keep it only on the competition whose suite JSON actually lists it

**CONSTRAINT:** A writer belongs to a competition ONLY when that competition's suite JSON `lanes[]` lists the provider AND the lane `run.ndjson` pipelines tip matches that competition's `pipelines_tip` (or both are `unknown` and the lane dir is that competition's `lane_dir`). MUST NOT copy hook scores, clones, or prose from another date's extract into this competition.

- Enforcement: Quote `lanes[].provider` from that scorecard; quote `pipelines dev <sha>` from ndjson line 1 when present
- Violation: STOP, revert catalog and canvas; report which suite the writer actually ran in

**CONSTRAINT:** An operator request to compare two models is NOT permission to merge competitions. IF the second model has no live lane on this pipelines tip: keep it on its own competition pill; tell the operator a fair pair needs a new `pipelines essays bench writers` lane on this tip. MUST NOT "fill in" with an older extract.

- Enforcement: Chat or canvas never shows two providers on one competition unless both pass lane-membership
- Violation: STOP, split back to catalog truth

**CONSTRAINT:** When the operator names lanes from more than one bench run, MUST complete the same-competition gate for every pair. IF any pair is NO: `separate_sections` only (history pills, one chart per selected id). MUST NOT `merge_on_canvas` onto one competition id.

- Enforcement: Gate blocks in working memory before canvas write; Decision is never merge_on_canvas when fingerprint is NO
- Violation: STOP, fix layout or remove the foreign lane

CORRECT:
```text
Suite JSON lists one lane; run.ndjson exists
→ extract hook attempts
→ Write canvases/essays-writers-turbo.canvas.tsx with embedded data
→ Chat: one sentence plus markdown link to the full canvas path
```

PROHIBITED:
```text
Bench exited 1
→ paste five hook paragraphs in chat as a table
→ no canvas file
```

PROHIBITED:
```text
Dec 4 Haiku 8.8 and Dec 7 turbo 4.0 on one hook bar chart
→ no competition label
→ implies one fair race when pipelines tip differed
```

PROHIBITED:
```text
Operator: put turbo and featured Gemma side by side on the 7th
→ copy 4 Dec featured extract (ee07da3, clone 5d5ca899) onto 7 Dec turbo competition (85ce597)
→ one BarChart 4.0 vs 8.7
```

CORRECT:
```text
Operator: put turbo and featured Gemma side by side on the 7th
→ 7 Dec suite lists only polypus_gemma_4_31b_turbo
→ featured stays on 4 Dec pill
→ tell the operator a fair pair is a new featured lane on 85ce597
```

## Fair comparison (pipeline competition)

A **competition** is one fair writer bake-off. All lanes in that competition share:

- The same `source_piece_id`
- The same `--content-form` (for example `opinion_essay`)
- The same `providers/content-pipelines` commit at bench time (record short SHA as **pipelines tip**)
- The same composition-relevant setup: gates, voicechecks, prompts, and plan steps that would change writer output or scores

Per-lane **writer** overlays (`config-overlay.yaml` generator provider, thinking, turbo model id) are variables **inside** the competition, not a new competition.

Any change in content-pipelines (or shared gate config) that would change what writers produce or how judges score them starts a **new competition**. MUST add a new dated section in [`notes/essay-writer-bench.md`](../../../notes/essay-writer-bench.md) with pipelines tip, content form, writers run, and scorecard path. MUST NOT retcon old sections.

**Record competition id** on extract (for canvas caption and notes):

```text
competition_id: <YYYY-MM-DD short slug> · pipelines <sha> · <content-form>
```

Resolve pipelines tip: `git -C providers/content-pipelines rev-parse --short HEAD` at the time of the bench run (from notes if already recorded; from git when documenting a fresh run).

### Same-competition gate

Before merging lanes from different suite JSON files or run folders:

```text
Candidate: [lane A competition_id] vs [lane B competition_id]
Fingerprint match (source_piece_id, content-form, pipelines tip, gate-relevant setup): YES: [quote both] / NO: [quote mismatch]
Decision: merge_on_canvas | separate_sections | single_competition_only
```

- IF one suite JSON only and no extra lanes: `single_competition_only` (default).
- IF YES fingerprints: `merge_on_canvas` only when both lanes are in the same suite JSON (or the same `lane_dir` + same `pipelines_tip`).
- IF NO: `separate_sections` only. MUST NOT merge onto one catalog `id`.

## Load gate (working memory)

Before extraction:

```text
Candidate: [quote the user sentence]
Bench canvas skill: YES: [quote trigger] / NO
Decision: LOAD | SKIP
```

IF this turn ran a live bench that wrote `tmp/bench/`: Decision is LOAD even when the operator did not name a canvas phrase. IF SKIP: do not run this skill's extract or canvas write.

## Step 0. Load competition catalog

1. MUST Read [`data/essay-writer-bench-competitions.yaml`](../../../data/essay-writer-bench-competitions.yaml).
2. IF missing: STOP (fail closed). Do not build a canvas from memory.
3. Embed catalog `competitions` in the canvas (newest first). Default selected competition: first list item unless the operator names an `id`.
4. For the selected competition, resolve `scorecard` and `lane_dir` from the catalog row.

### Changelog (Changed from previous)

When `previous_id` is non-empty:

```text
Candidate: [new id] vs [previous_id]
pipelines_tip both known and different: YES: [quote both SHAs] / NO
Decision: git_log | notes_only
```

- IF `git_log`: `git -C providers/content-pipelines log --oneline <oldtip>..<newtip> -- internal/pipelines/essays/` (cap 8 lines). Embed subject lines in the canvas `Callout`. IF either tip is `unknown`: `notes_only`.
- IF `notes_only`: show catalog `changed_from_previous` only.
- MUST NOT invent commit subjects.

### Record new competition (after a pipeline change)

When the operator starts a new bake-off after pipeline or gate changes:

1. Append one item to `data/essay-writer-bench-competitions.yaml` with all required fields (`reference.md`).
2. Add matching `notes_heading` section in `notes/essay-writer-bench.md`.
3. MUST fill `changed_from_previous` (never empty except the oldest seed competition).
4. MUST NOT append a row without `previous_id` unless it is the first seed.

## Step 1. Resolve inputs

1. **Suite JSON:** use the path the operator named. If none, pick the newest `essays-writers*.json` under `providers/content-pipelines/tmp/bench/` by modification time (run from site repo root).
2. **Lane dir:** default is the suite file's parent directory (same basename folder as the scorecard stem, or the directory containing provider subfolders). If the suite JSON references `config_overlay` paths, resolve lane roots next to those overlays.
3. Parse `source_piece_id` and `lanes[]` per `LaneCard` in `providers/content-pipelines/internal/pipelines/essays/bench/scorecard.go` (`provider`, `clone_piece_id`, `complete`, `failed_step`, `error`).

IF the suite file is missing: STOP (fail closed).

## Step 2. Lane-membership gate

For each candidate writer, complete this gate before adding it to a competition (catalog `writers`, canvas Stats, BarChart, or writer pills):

```text
Candidate: [provider] on competition [id]
Listed in THAT competition's suite JSON lanes[]: YES: [quote provider] / NO
ndjson "pipelines dev <sha>" matches catalog pipelines_tip, or lane_dir is this competition's dir: YES: [quote] / NO
Decision: include | omit
```

- **include** only when both lines are YES.
- Operator naming the provider this turn does not change a NO.
- IF omit: leave the writer on the competition whose scorecard lists it. MUST NOT copy the extract.

IF omit: do not add that writer to this competition.

## Step 3. Extract per included lane

Paths per lane: `{lane_dir}/{provider}/run.ndjson`, `{lane_dir}/{provider}/lane.json`, `{lane_dir}/{provider}/config-overlay.yaml`.

Follow [`reference.md`](reference.md) for:

- Hook lock score from info lines `Composition phase hook passed (score N)`
- Hook retry scores from `Composition phase hook retrying (score N)`
- `died_at` from `lane.failed_step` or suite lane card (for example `hook`, `conundrum`)
- Generator XML: `title`, `hook`, first `essay_blocks` item after hook lock (first middle)
- Fail criteria: parse `error` / ndjson `EVALUATION_FAILED` and retry info `content` into short `{ id, name, why }` callouts (dedupe by gate name; cap at five per attempt or phase)

**Hook locked** means a passed line exists with score ≥ 8.0 (pipeline lock threshold used in operator benches).

For lanes that **never** locked hook: build one **Attempt** per hook try from successive generator outputs on `plan_step` hook (including compensate tries if logged). Use fail text from the matching retry or final error.

For lanes that **locked** hook: embed the locked hook and title; embed the first conundrum middle and conundrum fail callouts from the first middle-phase failure.

**Display label:** human short name from provider key (for example `polypus_gemma_4_31b_turbo` → "Gemma 4 31B turbo", `polypus_gemma_4_31b` → "Gemma 4 31B featured", `polypus_claude_haiku_5_5` → "Claude Haiku 5.5"). **Run date:** from suite folder name or first ndjson `ts` (US short month, no em dash).

## Step 4. Write the canvas layout

MUST match this hierarchy (history first; see `reference.md` **History browser**):

1. `H1` Essay writer bench history
2. `Text` intro: scores comparable only inside the selected competition; shared `source_piece_id`
3. Competition `Pill` row (catalog `label`, newest first; `useState` for `selectedCompetitionId`)
4. `Callout` **Changed from previous** (pipelines tip old to new, `changed_from_previous`, optional git log subjects) when `previous_id` is set; omit on oldest seed
5. Selected competition body only:
   - `Text` caption: catalog `id`, `pipelines_tip`, `content_form`, `scorecard` path
   - `Row` of `Stat` for writers in this competition (hook score when known)
   - One `BarChart` for this competition only (omit chart when no writer has a numeric hook score from ndjson)
   - `Table`: Writer, Thinking, Hook, Died at (this competition)
   - Writer `Pill`s for lanes with extracted prose; summary table row only when not yet extracted
   - Hook attempts or locked hook + middle cards per Step 3
6. MUST NOT show a shared hook `BarChart` across competition pills; switching pills swaps the chart data.

Default export one React component. Prefer filename `essay-writer-bench-history.canvas.tsx`.

For **bench history** default canvas: embed full catalog and extracts for competitions that have ndjson on disk; use lane summary rows for older competitions without full extract.

## Step 5. Chat reply

MUST link the canvas with a markdown link using the **full absolute path** to the `.canvas.tsx` file. MAY add one sentence on opening it beside the chat. MUST NOT dump the full hook text in chat when the canvas shipped.

## Live bench (operator-requested rerun)

When the operator asks to run or restart `pipelines essays bench writers`, this skill's canvas steps are required in the same turn after the command exits (zero or non-zero).

**CONSTRAINT:** MUST Read and follow `providers/content-pipelines/docs/testing/benches.md` section **Polypus environment (live lanes)** before starting the command. That doc owns `POLYPUS_BASE_URL`, child inheritance, and the health check.

**CONSTRAINT:** MUST extract the new suite JSON and write or update the canvas before the user-facing reply. MUST NOT treat canvas as a follow-up the operator has to request.

- Enforcement: this turn produced a `.canvas.tsx` after the bench process exited
- Violation: STOP, extract, write the canvas, then send

CORRECT:
```text
bench writers exits 1 (one lane failed hook)
→ extract both lanes
→ update essay-writer-bench-history.canvas.tsx
→ chat links the canvas
```

PROHIBITED:
```text
bench writers exits 1
→ report pass false and clone ids in chat
→ canvas left for later
```

- Enforcement: Quote the env and health check from that procedure, or STOP before lanes
- Violation: STOP, load benches.md, fix env, rerun

## Out of scope

- Live `pipelines essays bench writers` rerun unless the operator asks separately (when they do, follow benches.md **Polypus environment**)
- Polish, translation, or sayings benches
- ACE / Meilisearch learnings wiring
- Edits under `providers/content-pipelines` for canvas emission
- Committing `.canvas.tsx` into the site git repo

## Pre-completion checklist

- [ ] **Canvas skill loaded:** canvas SKILL.md and sdk/index.d.ts read before write
      Method: Agent log or explicit Read before Write on `.canvas.tsx`
      Pass: Both read
      Fail: STOP, Read, then write

- [ ] **No invented data:** scores and prose trace to bench files
      Method: Spot-check each writer against `run.ndjson` / suite JSON
      Pass: Match
      Fail: STOP, re-extract

- [ ] **Lane-membership gate:** every writer on a competition is in that suite JSON
      Method: One gate block per writer; quote `lanes[].provider`
      Pass: No borrowed extracts
      Fail: STOP, remove the foreign lane

- [ ] **Same competition:** no hook chart mixes pipelines tips
      Method: every BarChart series traces to one `pipelines_tip`
      Pass: One chart per catalog id
      Fail: STOP, split or drop the foreign series

- [ ] **Typecheck:** Canvas TypeScript check on write reports no errors
      Method: Write tool result line
      Pass: no errors
      Fail: STOP, fix props per `index.d.ts`

- [ ] **Catalog loaded:** YAML present; new competition has `changed_from_previous`
      Method: Read `data/essay-writer-bench-competitions.yaml`
      Pass: Required fields on every item
      Fail: STOP, append or fix catalog before canvas

- [ ] **History layout:** competition pills before writer detail; one chart per selection
      Method: Canvas structure review
      Pass: No cross-competition BarChart
      Fail: STOP, split by `selectedCompetitionId`

- [ ] **Triggers registered:** overlay lists this skill's load phrases including **bench history**
      Method: Grep `bench history` in `.cursor/rules/site-always-rules-01-human-interaction.mdc`
      Pass: Present
      Fail: STOP, add trigger

- [ ] **Live bench Polypus env:** when this turn reran `bench writers`, followed `providers/content-pipelines/docs/testing/benches.md` **Polypus environment**
      Method: Read benches.md before the shell command
      Pass: Env exported and gateway checked per that section
      Fail: STOP, follow benches.md, rerun

- [ ] **Visible output:** if this turn ran a live bench, a `.canvas.tsx` was written or updated
      Method: canvas path exists; chat links it
      Pass: canvas file this turn
      Fail: STOP, write the canvas, then send