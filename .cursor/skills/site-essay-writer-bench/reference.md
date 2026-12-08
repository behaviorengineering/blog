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

Top-level `source_piece_id` is shared across competitions on this bake-off spine.

## File layout (operators)

```text
providers/content-pipelines/tmp/bench/
  essays-writers[-<slug>].json     suite scorecard (SuiteCard)
  essays-writers[-<slug>]/
    <provider>/
      lane.json                    LaneCard snapshot
      run.ndjson                   child process ndjson log
      config-overlay.yaml          per-lane generator provider + thinking flag
```

**SuiteCard JSON fields** (see `scorecard.go`): `source_piece_id`, `lanes[].provider`, `lanes[].clone_piece_id`, `lanes[].complete`, `lanes[].failed_step`, `lanes[].error`, `pass`.

**Lock threshold:** hook phase passes at score ≥ 8.0 when the log contains `Composition phase hook passed (score N)`.

## Live bench (`pipelines essays bench writers`)

When the operator asks the agent to run the bench (outside canvas-only scope):

- MUST export **`POLYPUS_BASE_URL`** (gateway host only, no `/v1`) in the shell that starts the parent `pipelines` process. MAY also set **`POLYPUS_URL`** when the operator uses that alias. Writer bench spawns child `pipelines essays composition generate` processes; they inherit this environment. If both are unset when operator `config.yaml` loads, every `polypus_*` provider resolves to **`http://127.0.0.1:1320`** (content-pipelines default).
- MUST use the same gateway the operator actually runs (often **`POLYPUS_BASE_URL` in** `providers/content-pipelines/process-compose.yaml`, for example a tailscale Polypus URL). MUST NOT assume loopback `:1320` is up.
- BEFORE starting lanes: verify reachability, for example `curl -sf "${POLYPUS_BASE_URL}/v1/models"`. IF connection refused or timeout: STOP; say Polypus env is missing or the gateway is down; do not start the bench.
- Live runs need full permissions: `required_permissions: ["all"]` when the agent invokes the bench (Postgres and Polypus).

Example:

```bash
cd providers/content-pipelines  # or content-pipelines repo root
POLYPUS_BASE_URL=https://polypus-local.manticore-powan.ts.net \
POLYPUS_URL=https://polypus-local.manticore-powan.ts.net \
pipelines essays bench writers \
  --source-piece-id … \
  --providers … \
  --base-config "$HOME/.config/content-pipelines/config.yaml" \
  …
```

See `providers/content-pipelines/README.md` (Polypus env) and `docs/testing/benches.md`.

## Pipeline competition (fair compare)

**Rules:**

- MUST compare hook scores and "who won" only among writers in the **same competition**.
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

`failed_step` on the lane card is usually the last `plan_step` when the child exits non-zero (see `parseCompositionNDJSON` in `bench/run.go`).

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

MUST keep `selectedCompetitionId` in `useState`. MUST filter all writer arrays by `catalogId === selectedCompetitionId`.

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
  diedAt: string;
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
- `BarChart`: `yMax={10}`, `referenceLines={[{ value: 8, label: "lock", tone: "success" }]}`.
- `Table` `rowTone`: `danger` for hook-fail row, `warning` for lock-then-middle-fail unless a single-lane canvas.

## Reference canvas

`~/.cursor/projects/Users-hector-Xynova-ai-behaviourengineering-site/canvases/essay-writer-bench-history.canvas.tsx`

Legacy cross-mix canvas `turbo-thinking-hook-fail.canvas.tsx` is superseded by the history browser.