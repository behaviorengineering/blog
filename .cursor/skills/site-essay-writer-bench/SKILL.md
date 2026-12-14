---
name: site-essay-writer-bench
description: >-
  Presents pipelines essays bench writers and bench arc results as a Cursor
  canvas: hook lock vs middle fail, arc proposal gate_score, journey-plan
  preview, writer pills, and fail callouts. Loads when the operator asks to
  present the bench, bench canvas,
  bench history, visualize writer bench, show bench results, essay writer bench,
  bench arc, or ALWAYS after a live writers, bench arc, polish, translation, or
  sayings run that wrote tmp/bench/. Reads
  data/essay-writer-bench-competitions.yaml for the historical list and changelog;
  extracts writers from suite JSON and per-lane run.ndjson; does not rerun the
  bench or edit content pipelines.
---

# Essay writer bench canvas

**Moral:** The deliverable is a Cursor canvas beside the chat, not an ndjson dump or a markdown results table. Scores and prose come from disk only. Writer scores are comparable only inside one **pipeline competition** (same setup that would change generation or gates). A pipeline change starts a new competition and MUST be recorded in `notes/essay-writer-bench.md`, not merged into an old leaderboard.

## When to load

Load when the operator names **present the bench**, **bench canvas**, **bench history**, **visualize writer bench**, **show bench results**, **essay writer bench**, or **bench arc**, and ALWAYS in the same turn after a live `pipelines essays bench writers`, `pipelines essays bench arc`, polish, translation, or sayings run that wrote `tmp/bench/`. A chat-only scorecard is not a finished bench.

**Catalog:** [`data/essay-writer-bench-competitions.yaml`](../../../data/essay-writer-bench-competitions.yaml) is the historical competition index (newest first in canvases) plus `source_pieces` (difficulty 1 Classroom Blind Spot; difficulty 2 Bach video pick). **Narrative:** [`notes/essay-writer-bench.md`](../../../notes/essay-writer-bench.md). Operator commands: `providers/content-pipelines` `pipelines essays bench writers` (composition hook/body) and `pipelines essays bench arc` (journey-plan weave / proposal `gate_score`). See `providers/content-pipelines/docs/testing/benches.md`, including **Polypus environment (live lanes)** when rerunning.

## Core constraints

**CONSTRAINT:** MUST Read `~/.cursor/skills-cursor/.kits/cursor-pages/canvas/SKILL.md` and `~/.cursor/skills-cursor/canvas/sdk/index.d.ts` before writing or editing any `.canvas.tsx` for this workflow.

- Enforcement: Canvas write is the last step; prior Read calls are named in the agent log
- Violation: STOP, Read both, fix imports and props, re-write the canvas

**CONSTRAINT:** MUST write exactly one `.canvas.tsx` under `~/.cursor/projects/<workspace>/canvases/<slug>.canvas.tsx`. MUST import only from `cursor/canvas` (including `useCanvasState`, `BarChart`, `Table`, `Pill`, `Callout`, `Stat`). MUST embed all bench data inline. MUST NOT use `fetch`, relative imports, or npm packages.

- Enforcement: File path and import grep on the canvas file
- Violation: STOP, rewrite the canvas per the canvas skill

**CONSTRAINT:** Competition, writer, and attempt selection MUST persist across canvas reloads. MUST store them with `useCanvasState` under stable keys (`selectedCompetitionId`, `selectedWriterId`, `selectedAttempt`). MUST NOT use `useState` for those three. A rebuild or reload MUST restore the last open competition, writer pill, and attempt pill.

- Enforcement: grep the canvas for `useCanvasState("selectedCompetitionId"` (and writer/attempt keys); grep MUST NOT find `useState(` for those selections
- Violation: STOP, switch those hooks to `useCanvasState`, re-write the canvas

CORRECT:
```tsx
const [compId, setCompId] = useCanvasState("selectedCompetitionId", COMPETITIONS[0].id);
```

PROHIBITED:
```tsx
const [compId, setCompId] = useState(COMPETITIONS[0].id);
```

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

**CONSTRAINT:** After a live `pipelines essays bench arc` run, MUST plot suite JSON `gate_score` (and `failed_step` / ndjson `EVALUATION_FAILED` on incomplete lanes). MUST NOT treat a missing `Composition phase hook passed` line as a missing extract. MUST NOT write a one-off `essays-arc-*.canvas.tsx` instead of `essay-writer-bench-history.canvas.tsx`.

- Enforcement: score-metric gate in Step 3 is `plot_gate_score`; catalog row exists; history canvas updated
- Violation: STOP, re-extract gate scores, append catalog, update the history canvas

CORRECT:
```text
bench arc suite has gate_score 8.31 and 5.58
→ plot those numbers; catalog + history canvas
```

PROHIBITED:
```text
bench arc suite has gate_score
→ skip extract because hook passed lines are absent
→ standalone r5 canvas only
```

**CONSTRAINT:** A complete arc lane (`complete` true and `gate_score` set) MUST show the woven journey plan on the history canvas writer card. Concatenate `essays_arc_weave` generator `chunk` lines, take the last generation, and embed the first `<candidate_phase_plans>` `<item>` as five labeled lines (`HOOK:`, `BLOCK 1:`, `BLOCK 2:`, `BLOCK 3:`, `CLOSE:`). MUST NOT ship a complete arc writer with an empty `plan`. MUST NOT hide the Journey plan card behind a missing hook extract.

- Enforcement: every complete `plot_gate_score` writer has a non-empty `plan`; the selected writer card renders that text under Journey plan
- Violation: STOP, re-extract weave XML from `run.ndjson`, fill `plan`, re-write the history canvas

CORRECT:
```text
Luna gate 8.31 complete
→ Journey plan card shows HOOK / BLOCK 1-3 / CLOSE from the last weave generation
```

PROHIBITED:
```text
Luna gate 8.31 complete
→ writer pills + failSummary only
→ plan field empty
```

**CONSTRAINT:** Journey plan on the canvas MUST be five stacked paragraphs, one labeled line each. Split `plan` on newlines. Render `HOOK:`, `BLOCK 1:`, `BLOCK 2:`, `BLOCK 3:`, and `CLOSE:` as separate `Text` nodes (label semibold, rest of the sentence after the colon). This applies to arc weave plans and to composition `--until-phase plan` plans. MUST NOT put all five lines in one `Text`. MUST NOT rely on CSS `white-space: pre-wrap` as the only split.

- Enforcement: count `Text` children under the Journey plan card; Pass is five (or one "weave never ran" line on incomplete arc lanes)
- Violation: STOP, split `plan` on `\n`, re-write the canvas

CORRECT:
```text
Journey plan
HOOK: Open the tension...
BLOCK 1: Use a chess program...
BLOCK 2: Trace second-order perception...
BLOCK 3: Show that treating behavior as proof...
CLOSE: Shift the standard from fluent behavior...
```

PROHIBITED:
```text
Journey plan
HOOK: ... BLOCK 1: ... BLOCK 2: ... BLOCK 3: ... CLOSE: ...
```

**CONSTRAINT:** The writer table Outcome column MUST say whether the lane finished or failed. Complete arc with `gate_score`: `completed weave`. Incomplete arc: `died at elaborate (no plan)`, `died at shortlist`, or `died at weave`. Hook lock then stop: `stopped after hook` or `stopped after plan`. Failures: `died at hook`, `died at first middle`, `died at assembly`. MUST NOT use the header Died at. MUST NOT show a bare step name (`weave`, `hook`) on a finished lane.

- Enforcement: grep the canvas Outcome header and `completed weave` for every complete arc writer; no table header `Died at`
- Violation: STOP, map `failed_step` through `outcomeLabel`, re-write the canvas

CORRECT:
```text
Outcome
completed weave
died at elaborate (no plan)
```

PROHIBITED:
```text
Died at
weave
elaborate
```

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

- The same `source_piece_id` (same catalog `source_pieces` difficulty)
- The same `--content-form` (for example `opinion_essay` or `video`)
- The same `providers/content-pipelines` commit at bench time (record short SHA as **pipelines tip**)
- The same composition-relevant setup: gates, voicechecks, prompts, and plan steps that would change writer output or scores

Difficulty 2 (`2c648910-bbfc-4b57-b221-5d7df3091745`, `content_form=video`) is not comparable to difficulty 1 Classroom Blind Spot suites. MUST NOT merge those lanes onto one competition id.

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
5. IF the suite `source_piece_id` is not the catalog default: MUST set `source_piece_id` on that row and MUST NOT inherit difficulty 1.

### Record new source piece (difficulty)

When the operator names a new frozen source as the next difficulty:

1. Append one item to catalog `source_pieces` (`difficulty`, `id`, `title`, `content_form`, `notes_heading`).
2. Add matching `## The job (difficulty N)` in `notes/essay-writer-bench.md`.
3. MUST NOT invent a `competitions` row until `pipelines essays bench writers` writes a suite JSON for that id.
4. MUST NOT mutate the live WIP notes, arc, or `content_form` in order to catalog it.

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

Follow [`reference.md`](reference.md) for the signals. Before plotting or filling the score column, complete this gate in working memory:

```text
Candidate: [provider] on [suite JSON]
Suite lanes[] has numeric gate_score, or command was bench arc: YES: [quote] / NO
ndjson has Composition phase hook passed (score N) or retrying: YES: [quote] / NO
Decision: plot_gate_score | plot_hook_score | summary_only
```

- IF `plot_gate_score`: embed suite `gate_score` as the chart/table metric. Store `failed_step` internally (`shortlist`, `elaborate`, `weave`). Display Outcome, not Died at: complete + `gate_score` is `completed weave`; incomplete is `died at <failed_step>` (elaborate may add `(no plan)`). Fail callouts from ndjson `EVALUATION_FAILED` (or suite `error` when the card only says `exit status 1`). MUST concatenate `essays_arc_weave` generator chunks and embed the first `candidate_phase_plans` item (five HOOK / BLOCK / CLOSE lines) on the writer card as `plan`. MUST NOT look for `Composition phase hook passed`. MUST NOT leave a complete arc lane with an empty plan preview. MUST NOT put `weave` alone in the Outcome column on a complete lane.
- IF `plot_hook_score`: hook lock from `Composition phase hook passed (score N)`; retries from `Composition phase hook retrying (score N)`; store `failed_step` (for example `hook`, `conundrum`); Outcome is `died at hook`, `stopped after hook` when hook locked, `died at first middle`, or `died at assembly`. Generator XML `title`, `hook`, first `essay_blocks` item after lock.
- IF `summary_only`: suite JSON complete/error only. MUST NOT invent a hook or gate number.

Fail criteria (both plot decisions): parse `error` / ndjson `EVALUATION_FAILED` and retry info `content` into short `{ id, name, why }` callouts (dedupe by gate name; cap at five per attempt or phase).

**Hook locked** means a passed line exists with score ≥ 8.0 (pipeline lock threshold used in operator benches). **Arc complete** means the suite lane `complete` is true and `gate_score` is present.

For lanes that **never** locked hook: build one **Attempt** per hook try from successive generator outputs on `plan_step` hook (including compensate tries if logged). Use fail text from the matching retry or final error.

For lanes that **locked** hook: embed the locked hook and title; embed the first conundrum middle and conundrum fail callouts from the first middle-phase failure.

**Display label:** human short name from provider key (for example `polypus_gemma_4_31b_turbo` → "Gemma 4 31B turbo", `polypus_gemma_4_31b` → "Gemma 4 31B featured", `polypus_claude_haiku_5_5` → "Claude Haiku 5.5"). **Run date:** from suite folder name or first ndjson `ts` (US short month, no em dash).

## Step 4. Write the canvas layout

MUST match this hierarchy (history first; see `reference.md` **History browser**):

1. `H1` Essay writer bench history
2. `Text` intro: scores comparable only inside the selected competition; same `source_piece_id` and `content_form`
3. Competition `Pill` row (catalog `label`, newest first; `useCanvasState` for `selectedCompetitionId`)
4. `Callout` **Changed from previous** (pipelines tip old to new, `changed_from_previous`, optional git log subjects) when `previous_id` is set; omit on oldest seed
5. Selected competition body only:
   - `Text` caption: catalog `id`, `pipelines_tip`, `content_form`, `scorecard` path
   - `Row` of `Stat` for writers in this competition (hook score or arc `gate_score` when known)
   - One `BarChart` for this competition only (omit chart when no writer has a numeric hook or gate score from this suite)
   - `Table`: Writer, Thinking, Hook or Gate, Outcome (this competition)
   - Writer `Pill`s for lanes with extracted prose; summary table row only when not yet extracted
   - Hook attempts or locked hook + middle cards per Step 3
   - Arc complete lanes: Journey plan card with the five-line weave plan (always, not optional)
   - Journey plan body: one `Text` per labeled line (HOOK, BLOCK 1, BLOCK 2, BLOCK 3, CLOSE); label semibold
6. MUST NOT show a shared hook `BarChart` across competition pills; switching pills swaps the chart data.

Default export one React component. Prefer filename `essay-writer-bench-history.canvas.tsx`.

For **bench history** default canvas: embed full catalog and extracts for competitions that have ndjson on disk; use lane summary rows for older competitions without full extract.

## Step 5. Chat reply

MUST link the canvas with a markdown link using the **full absolute path** to the `.canvas.tsx` file. MAY add one sentence on opening it beside the chat. MUST NOT dump the full hook text in chat when the canvas shipped.

## Live bench (operator-requested rerun)

When the operator asks to run or restart `pipelines essays bench writers` or `pipelines essays bench arc`, this skill's canvas steps are required in the same turn after the command exits (zero or non-zero).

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

CORRECT:
```text
bench arc exits 0 or 1 (gate_score and/or elaborate fail)
→ append catalog row + notes heading
→ extract gate_score and EVALUATION_FAILED from ndjson
→ update essay-writer-bench-history.canvas.tsx
→ chat links the canvas
```

PROHIBITED:
```text
bench writers exits 1
→ report pass false and clone ids in chat
→ canvas left for later
```

PROHIBITED:
```text
bench arc exits
→ one-off essays-arc-*.canvas.tsx
→ skip catalog, notes, and essay-writer-bench-history.canvas.tsx
```

- Enforcement: Quote the env and health check from that procedure, or STOP before lanes
- Violation: STOP, load benches.md, fix env, rerun

## Out of scope

- Live `pipelines essays bench writers` or `bench arc` rerun unless the operator asks separately (when they do, follow benches.md **Polypus environment**)
- Polish, translation, or sayings benches that did not write `tmp/bench/` this turn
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

- [ ] **Nav persists:** competition, writer, and attempt use `useCanvasState`
      Method: grep canvas for the three keys; no `useState` for those
      Pass: `useCanvasState` for all three
      Fail: STOP, switch hooks, re-write the canvas

- [ ] **Outcome column:** table says completed vs died, never Died at weave on a finish
      Method: grep Outcome header; complete arc rows show `completed weave`
      Pass: no `Died at` header; complete lanes not labeled `weave` alone
      Fail: STOP, map through `outcomeLabel`, re-write the canvas

- [ ] **History layout:** competition pills before writer detail; one chart per selection
      Method: Canvas structure review
      Pass: No cross-competition BarChart
      Fail: STOP, split by `selectedCompetitionId`

- [ ] **Triggers registered:** overlay lists this skill's load phrases including **bench history**
      Method: Grep `bench history` in `.cursor/rules/site-always-rules-01-human-interaction.mdc`
      Pass: Present
      Fail: STOP, add trigger

- [ ] **Arc plan preview:** every complete `bench arc` lane has a five-line Journey plan on the writer card
      Method: `Writer.plan` contains HOOK / BLOCK 1 / BLOCK 2 / BLOCK 3 / CLOSE from weave ndjson
      Pass: no complete arc lane with empty plan
      Fail: STOP, extract weave XML, fill plan, re-write the canvas

- [ ] **Journey plan format:** labeled lines are separate paragraphs, not one wrapping block
      Method: Journey plan card has one `Text` per HOOK / BLOCK / CLOSE line (or one never-ran line)
      Pass: five stacked lines (or never-ran); labels semibold
      Fail: STOP, split on newlines, re-write the canvas

- [ ] **Live bench Polypus env:** when this turn reran `bench writers` or `bench arc`, followed `providers/content-pipelines/docs/testing/benches.md` **Polypus environment**
      Method: Read benches.md before the shell command
      Pass: Env exported and gateway checked per that section
      Fail: STOP, follow benches.md, rerun

- [ ] **Visible output:** if this turn ran a live bench, a `.canvas.tsx` was written or updated
      Method: canvas path exists; chat links it
      Pass: canvas file this turn
      Fail: STOP, write the canvas, then send