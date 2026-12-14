# Essay writer bench canvas reference

LOAD-WHEN: extracting `run.ndjson`, editing the competition catalog, or building `site-essay-writer-bench` canvases.

## Competition catalog (`data/essay-writer-bench-competitions.yaml`)

Host index; git-tracked. One YAML list item per fair bake-off.

**Required fields per item:**

| Field | Purpose |
| --- | --- |
| `id` | kebab-case unique key for pills and canvas state |
| `date` | ISO date |
| `label` | Short pill text |
| `content_form` | e.g. `opinion_essay` |
| `pipelines_tip` | short SHA or `unknown` |
| `scorecard` | path to suite JSON |
| `lane_dir` | folder with provider subdirs |
| `notes_heading` | exact `##` line in `notes/essay-writer-bench.md` |
| `writers` | provider keys in this competition |
| `previous_id` | prior catalog `id` or empty string |
| `changed_from_previous` | 1-4 sentences; empty only on oldest seed |
| `source_piece_id` | optional on a row; when omitted, inherit top-level `source_piece_id` |

Top-level `source_piece_id` is the default (difficulty 1) bake-off spine. Catalog `source_pieces` lists every frozen source (difficulty, id, `content_form`, notes heading). A different `source_pieces[].id` is a different job. MUST NOT mix those suites on one hook chart. MUST NOT append a `competitions` row for a new source until a suite JSON exists. When a suite uses difficulty 2 or later, set that row's `source_piece_id` explicitly.

## File layout (operators)

```text
providers/content-pipelines/tmp/bench/
  essays-writers[-<slug>].json     suite scorecard (SuiteCard) for composition
  essays-writers[-<slug>]/
    <provider>/
      lane.json                    LaneCard snapshot
      run.ndjson                   child process ndjson log
      config-overlay.yaml          per-lane generator provider + thinking flag
  essays-arc[-<slug>].json         suite scorecard for bench arc (journey-plan weave)
  essays-arc[-<slug>]/
    <provider>/                    same lane files; child is arc-proposal generate
```

**SuiteCard JSON fields** (see `scorecard.go`): `source_piece_id`, `lanes[].provider`, `lanes[].clone_piece_id`, `lanes[].complete`, `lanes[].failed_step`, `lanes[].error`, `lanes[].gate_score` (arc weave success), `pass`.

**Lock threshold:** hook phase passes at score ≥ 8.0 when the log contains `Composition phase hook passed (score N)`.

**Live bench env:** when the operator asks to rerun `pipelines essays bench writers` or `pipelines essays bench arc`, follow `providers/content-pipelines/docs/testing/benches.md` section **Polypus environment (live lanes)**. Do not duplicate that procedure here.

## Pipeline competition (fair compare)

**Rules:**

- MUST compare hook scores, plan scores, or arc `gate_score` and "who won" only among writers in the **same competition**.
- MUST record each competition in `notes/essay-writer-bench.md` with pipelines tip, `--content-form`, source piece id, writers, and scorecard path.
- MUST start a new competition when content-pipelines (or shared gate setup) changes anything that would change writer output or judge scores. Writer provider / thinking / turbo choices are in-competition variables.
- MUST NOT use one hook `BarChart` across competitions. Use one chart per catalog `id`.
- MUST NOT copy a writer into another competition because the operator asked for a side-by-side on a date. Membership is suite JSON plus matching pipelines tip only. See SKILL.md **Lane-membership gate**.

Incident (do not repeat): 2026-12-07 turbo suite listed only `polypus_gemma_4_31b_turbo`. Putting 4 Dec featured Gemma (`ee07da3`) on that pill made a fake 4.0 vs 8.7 race.

**Fingerprint fields:**

| Field | Source |
| --- | --- |
| `source_piece_id` | suite JSON |
| `content_form` | bench CLI flag; notes section |
| `pipelines_tip` | `git -C providers/content-pipelines rev-parse --short HEAD` at run time |
| `competition_id` | `YYYY-MM-DD` slug + tip + form, for captions |

```text
competition_id: 2026-12-04 · pipelines ee07da3 · opinion_essay
```

## NDJSON lines to scan

Each line is one JSON object. Prefer scanning in file order.

| Signal | `type` | Match in `content` or fields |
| --- | --- | --- |
| Hook try start | `info` | `Composition phase hook (attempt` + `plan_step":"hook"` |
| Hook retry | `info` | `Composition phase hook retrying (score` |
| Hook lock | `info` | `Composition phase hook passed (score` |
| Phase fail marker | `info` | `Composition phase` + `error` in content + `plan_step` |
| Terminal error | `error` | `message` often `EVALUATION_FAILED:` |
| Arc child banner | `info` | first line `pipelines ` plus version (not always `pipelines dev <sha>`) |
| Arc fail in log | stderr/info | `EVALUATION_FAILED:` on exclude/topic conflict; `failed_step` is `shortlist`, `elaborate`, or `weave` |

`failed_step` on a **writers** lane card is usually the last `plan_step` when the child exits non-zero (see `parseCompositionNDJSON` in `bench/run.go`). On an **arc** lane card it is the last arc-proposal step (`parseArcNDJSON`).

**Arc score:** use suite JSON `lanes[].gate_score`. MUST NOT require `Composition phase hook passed`. If the suite `error` is only `exit status 1`, copy the `EVALUATION_FAILED` line from that lane's `run.ndjson`.

## Generator XML (essays_arc_weave)

Watch for:

```text
module_start  module=essays_arc_weave  actor=generator
chunk         module=essays_arc_weave  (append content)
module_end    module=essays_arc_weave  actor=generator
```

Concatenate chunks between start and end. Repeated pairs are separate weave generations; use the **last** generation on a complete lane.

**Extract** the first `<item>` inside `<candidate_phase_plans>` (strip CDATA). Keep the five labeled lines:

```text
HOOK: ...
BLOCK 1: ...
BLOCK 2: ...
BLOCK 3: ...
CLOSE: ...
```

Put that text on the canvas writer as `plan` with a real newline after each labeled line.

The history canvas MUST render a Journey plan card whenever `plan` is set. MUST split `plan` on `\n` and render **one `Text` per line**:

```text
HOOK: ...
BLOCK 1: ...
BLOCK 2: ...
BLOCK 3: ...
CLOSE: ...
```

Label (through the colon) is `weight="semibold"`; the rest of the sentence is normal. MUST NOT dump the five lines into one wrapping `Text`. MUST NOT use `white-space: pre-wrap` as the only split. Incomplete lanes (died at `elaborate` / `shortlist`) have no weave; the card may say weave never ran. MUST NOT invent HOOK/BLOCK lines.

CORRECT canvas body:

```tsx
<Stack gap={12}>
  {lines.map((line, i) => (
    <Text key={i}>
      <Text as="span" weight="semibold">{label}</Text> {rest}
    </Text>
  ))}
</Stack>
```

PROHIBITED canvas body:

```tsx
<Text>{writer.plan}</Text>
```

## Generator XML (essays_composition)

Watch for:

```text
module_start  module=essays_composition  actor=generator
chunk         module=essays_composition  (append content)
module_end    module=essays_composition  actor=generator
```

Concatenate all `chunk` `content` strings between start and end into one XML string. Repeated start/end pairs are **separate generations** (hook attempt 1, hook attempt 2, first conundrum try, …).

**Extract fields** from the concatenated XML (CDATA or plain inner text):

- `<title>...</title>`
- `<hook>...</hook>`
- `<essay_blocks>...</essay_blocks>` (first `<item>` block for first middle)

Example extraction approach (agent or one-off script): regex or lightweight XML parse; strip CDATA wrappers.

## Mapping generations to UI

```text
generations in order
 |
 +-- plan_step hook, no prior pass line for this lane
 |    each generation → one Attempt { n, title, hook, fails[] }
 |    fails from the next "retrying" line or final error text for that try
 |
 +-- after "hook passed"
      first generation on plan_step conundrum (or first essay_blocks after lock)
      → middleOpens + conundrumFails[]
```

**Fail callouts:** Parse gate names from retry `content` or `lane.error` bullets (for example `essays_transition_smoothness` → name "Stitch"; `roster_cadence` → "Roster cadence"; `Fix Hook` sub-bullets → previewing, contrast, actor-subject). Assign stable ids `C1`, `C2`, … per attempt. `why` is one plain sentence, no em dash.

## Thinking label from config-overlay.yaml

For the lane's `provider` key under `ai_providers`:

```yaml
polypus_gemma_4_31b_turbo:
  thinking: true
  model: deepinfra/google/gemma-4-31B-it-turbo
```

Canvas **Thinking** column:

- `thinking: true` → `on`
- `thinking: false` or absent on featured fp8 lane → `off`
- Haiku or providers with no thinking flag → `n/a`

**Turbo** is the model id / provider name (`*_turbo`), not a substitute for the thinking flag.

## History browser layout

```text
H1 history
competition Pills (catalog order, newest first)
Callout changed from previous (if previous_id)
selected competition only:
  Stats, one BarChart, Table, writer Pills, prose cards
```

MUST keep `selectedCompetitionId`, `selectedWriterId`, and `selectedAttempt` in `useCanvasState` (not `useState`) so a reload restores the last navigation. MUST filter all writer arrays by `catalogId === selectedCompetitionId`.

## Canvas layout template (structural)

Types to embed (inline in the canvas file):

```typescript
type CompetitionEntry = {
  id: string;
  label: string;
  pipelinesTip: string;
  contentForm: string;
  changedFromPrevious: string;
  previousId: string;
  previousPipelinesTip?: string;
  gitLogSubjects?: string[];
  scorecard: string;
};
```

```typescript
type FailCriterion = { id: string; name: string; why: string };
type Attempt = { n: number; title: string; hook: string; fails: FailCriterion[] };
type Writer = {
  id: string; // slug unique in this canvas
  catalogId: string; // matches catalog id
  label: string;
  provider: string;
  date: string;
  clone: string; // short prefix of clone_piece_id
  thinking: string;
  hookScore: number;
  hookLocked: boolean;
  diedAt: string; // last pipeline step; table shows outcomeLabel, never a bare step on a finished lane
  failSummary: string;
  title: string;
  hook: string;
  attempts?: Attempt[];       // hook-fail lanes
  middleOpens?: string;       // lock-then-middle-fail lanes
  conundrumFails?: FailCriterion[];
};
```

**Rules:**

- MUST import `BarChart` from `cursor/canvas` (not `cursor/canvas/charts` unless that path is re-exported; prefer main package per existing bench canvas).
- MUST NOT use `fontStack`, `useHostTheme` for monospace, or other exports absent from `index.d.ts`.
- MUST use `Text size="small"` for captions.
- `BarChart`: `yMax={10}`, `referenceLines={[{ value: 8, label: "lock", tone: "success" }]}`. Arc series name is `Gate score (0–10)`; hook series stays `Hook score`.
- `Table` headers include Outcome (not Died at). `rowTone`: `danger` for hook-fail or arc incomplete row, `warning` for lock-then-middle-fail unless a single-lane canvas, `success` for arc complete with `gate_score`.

## Reference canvas

`~/.cursor/projects/Users-hector-Xynova-ai-behaviourengineering-site/canvases/essay-writer-bench-history.canvas.tsx`

Legacy cross-mix canvas `turbo-thinking-hook-fail.canvas.tsx` is superseded by the history browser.