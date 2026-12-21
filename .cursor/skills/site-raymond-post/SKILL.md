---
name: site-raymond-post
description: >-
  Authors Everyone ❤️ Raymond single-panel strips under
  content/cognitive-memetics/raymond/: pitches gags from reference.md catalog,
  generates Nano Banana art prompts, drafts EN/ES front matter and teasers
  (Dawg Raymond / Raymond el perro), creates art-brief.txt, and builds
  linkedin.txt sidecars. Use when the user asks for Raymond strips, pitches,
  prompts, or bundles.
---

# Everyone ❤️ Raymond Strip Authoring

## Goal

End-to-end authoring of single-panel corporate satire strips starring **Raymond**, the junior dog from *Cube-Cows* (*Just smaller*), published on Fridays under `content/cognitive-memetics/raymond/`.

This skill owns:
1. **Gag ideation and pitching** using the corporate pathology catalog in `reference.md`.
2. **Nano Banana image prompts** using the proven square prompt template.
3. **Bundle scaffolding** (`index.md`, `index.es.md`, `art-brief.txt`, `linkedin.txt`, and image conversion).

---

## Author Premise & Core Satire Engine

> Raymond is the junior dog from *Cube-Cows* (*Just smaller*), fresh out of uni, as he walks into corporate shenanigans with a notebook open.
> He does not fix the system. He takes notes. Each strip is one office move he cannot unsee: out of uni, straight back to preschool.

The comedy is **innocent forensic compliance**. Raymond does not yell, lecture, or rebel. He complies literally with management's grand announcements, and his calm, handwritten field notes expose the empty ritual underneath.

### The Three-Beat Gate

Every Raymond strip must satisfy this contrast:

```text
 [1. The Corporate Mandate]
   Management or HR announces an abstract virtue or policy
             |
             v
 [2. The Literal Void]
   The actual physical environment shows an empty room, a loop, or zero evidence
             |
             v
 [3. The Forensic Note]
   Raymond quietly records the reality in his notepad with deadpan compliance
```

---

## References

| File | Role |
|------|------|
| **`reference.md`** | Catalog of corporate pathologies (`R-T1` through `R-T14`), mandates, and satire engines |
| **`characters-and-world.md`** | Character profiles (Raymond, Cow Managers, Hyenas), office environments, and approved color palette |
| **`.cursor/skills/site-cognitive-memetics-content/SKILL.md`** | Cognitive-Memetics umbrella section rules and metadata conventions |
| **`.cursor/skills/site-linkedin-post/SKILL.md`** | Fold-first LinkedIn sidecar formatting rules |

---

## Core Constraints

**CONSTRAINT:** Gag pitches MUST cite a theme id (`R-T#`) from `reference.md` and MUST name all three beats of the engine (Mandate, Literal Void, Forensic Note).
- Enforcement: Each pitch candidate fills the pitch gate before presentation to the user.
- Violation: STOP, rewrite the pitch or discard.

**CONSTRAINT:** Character casting MUST follow `characters-and-world.md`.
- Raymond is a small tan cartoon dog with a forest-green collar, brass tag, pencil, and notepad.
- Coworkers and managers are anthropomorphic cows and bulls in business-casual attire.
- Specialist presenters (slick consultants, AI hype peddlers) may be hyenas.
- MUST NOT use ants, frogs, lizards, or snakes (strictly reserved for *Reptilocracy*).

**CONSTRAINT:** Schedule, folder, and numbering rules:
- Published bundles MUST use a **Friday calendar date** in the folder name and `date` front matter (`YYYY-MM-DD`).
- Sequential `heading_code` (e.g. `R1`, `R2`, ..., `R15`).
- `project: 'Everyone ❤️ Raymond 🐕📓'`.
- `type: panel`.
- `categories: ["Cognitive-Memetics", "Raymond"]`.

**CONSTRAINT:** Mandatory tags in front matter:
- MUST include: `"EveryoneLovesRaymond"`, `"PetLife"`, `"TheCutestDog"`, `"OfficeCulture"`, `"OfficeSatire"`.
- MUST include 1 or 2 episode-specific tags (e.g. `"AdminNightmare"`, `"BuzzwordHell"`, `"PerformanceReview"`, `"ReturnToOffice"`).
- MUST NOT add bare `"Raymond"`, `"Dog"`, or `"Dogs"`.

**CONSTRAINT:** Teaser and character naming rules:
- English `description` MUST start with `"This week, ..."` and MUST include the exact character label **`Dawg Raymond`** (not "Raymond the dog").
- English `description` MUST apply Markdown `**bold**` on 3 to 5 key joke-spine words per `revise-emphasis`.
- Spanish `description` in `index.es.md` MUST include **`Raymond el perro`** (or `perros`).
- MUST NOT use the em dash (U+2014) in any output.

**CONSTRAINT:** Strict text budget in Nano Banana image prompts:
- Speech bubbles: Maximum 6 to 10 words per bubble. Short, punchy, spoken conversational beats.
- In-scene displays or whiteboards: Maximum 1 short header and 1 to 2 visual metrics (e.g. `SYSTEM STATUS: 0 ACTIVE USERS` or `COMPETENCY LOG: 0/47 SELECTED`). MUST NOT put detailed schedules, multi-line agendas, or long lists.
- Raymond's notepad: Maximum 2 to 4 large block words (e.g. `WRITING THINGS DOWN ✓`, `INCIDENTS: 0 / DOGS: 1`, `MEETINGS TODAY: 7`). MUST NOT put multi-line sentences or paragraphs.
- Zero redundant text: Do not add wall banners or background signs when the whiteboard or screen already carries the premise.

**CONSTRAINT:** LinkedIn sidecar (`linkedin.txt`) formatting:
- Line 1: Plain-text copy of English `description` (with Markdown bold stripped).
- Blank line.
- Line 3: `🟣 {heading_code}: Everyone ❤️ Raymond 🐕📓`.
- Blank line.
- Exact "But why" block from `i18n/en.toml` (`raymondProjectAboutTitle` and `raymondProjectAboutBody`).
- Blank line.
- Hashtags mirroring all front matter tags.
- Blank line.
- Closing links: `🧷 Full post (site) →` with EN and ES permalinks, blank line, then `🔗 Everyone ❤️ Raymond (English) → https://behaviorengineering.ai/categories/raymond/`.

---

## Nano Banana Prompt Recipe

Nano Banana requires high specificity in style, setting, wardrobe, character posture, text budget, and palette. Always format art prompts using this exact schema:

```text
IMAGE RATIO: 1:1 (square)

SCENE & VARIATION DIRECTIVE:

Style:
Single-panel 2D newspaper comic strip art, bold uniform black ink outlines, flat cel-shaded coloring, uncluttered background. High-contrast white speech bubbles with rounded corners and thick black borders. Large, readable sans-serif comic lettering.

Scenario / Setting: [Specific corporate space: e.g. Executive strategy room with a dusty-rose accent wall, slate-gray carpet, and a large mounted glass whiteboard showing...]

Wardrobe / Palette:

[Manager / Cow / Hyena]: [Species, clothing style and colors, accessories like badge or lanyard, posture, facial expression]

Raymond: Small tan cartoon dog with a distinct brown patch over his left eye, forest-green collar with a round brass tag, spiral notepad, and yellow pencil. [Specific posture, where he sits or stands; bored, half-lidded eyes, flat neutral mouth]

Palette: Dusty rose, slate blue, charcoal gray, cream, forest green, [1-2 accent colors], dry-erase black.

Gag & Dialogue:

[Display or whiteboard: 1 short header + 1 metric, strictly under 6 words total]

Speech Bubble ([Manager]): "[Oblivious corporate mandate, strictly under 10 words]"
Speech Bubble (Raymond): "[Dry forensic observation, strictly under 10 words]"

Raymond's Notepad:
“[2 to 4 large block words, e.g. WRITING THINGS DOWN ✓ or INCIDENTS: 0]”
```

---

## Proven Prompt Examples

### 1. From-Scratch Scene Generation (Dual Speech Bubbles)

Use this pattern when drafting a fresh scene panel. Notice the explicit speech bubbles for both the cow executive and Raymond, the contrast between the vacant space and management's mandate, and Raymond's deadpan posture:

```text
IMAGE RATIO: 1:1 (square)
SCENE & VARIATION DIRECTIVE:

Scenario / Setting: Cavernous, mostly vacant open-plan office / cafeteria commons with a muted slate-blue accent wall, light polished concrete floor, endless rows of empty modular workstations, and a large central six-person wooden bench table.

Wardrobe / Palette:
Cow: Heather-gray zip cardigan over a pale lavender collared shirt, charcoal trousers.
Raymond: Forest-green collar with a round brass tag.
Palette: Slate blue, heather gray, pale lavender, charcoal, warm natural wood, forest green, and concrete gray.

Gag & Dialogue:
An oversized humanoid cow executive stands proudly in the middle of the empty, echoing office floor, gesturing with an enthusiastic, open-palmed sweep toward a long stretch of completely unoccupied desks with a calm, self-satisfied, oblivious smile. At the massive six-person wooden bench table in the foreground, Raymond the small tan cartoon dog sits entirely alone with a small metal lunchbox, a half-eaten sandwich, and his spiral notepad. Raymond stares straight ahead with a flat, deadpan, quietly skeptical expression and one eyebrow slightly raised.

Speech Bubble (Cow, gesturing to empty office): "We just think collaboration happens best in person."
Speech Bubble (Raymond, sitting alone at the large table): "Collaborating. With myself. Very productive lunch so far."
```

### 2. Iterative Image Refinement / Text & Expression Fix

Use this pattern when editing an existing generated image where the composition and environment are solid, but Raymond's expression, speech bubble, or notepad text need surgical correction:

```text
Edit the existing image. Preserve the room, cows, printer, paper stack, colors, composition, and the manager’s speech bubble exactly as they are.

Keep Raymond’s original bored, half-lidded eyes and calm deadpan expression. Do not give him wide eyes, raised eyebrows, or a surprised open mouth.

Show Raymond writing in his spiral notepad with the yellow pencil while speaking the same thought out loud.

Replace Raymond’s current speech bubble with this shorter, fully readable bubble:

“We schedule meetings
to stay in the loop.”

Write the same exact text clearly in the notepad:

“We schedule meetings
to stay in the loop.”

Preserve the exact spelling and wording. Do not add any other text, labels, or speech bubbles. Do not change Raymond’s collar, tag, size, or position.
```

---

## Authoring Workflow

### Step 1: Scan Shipped Episodes & Pick Themes
Check existing episodes under `content/cognitive-memetics/raymond/` to ensure the next episode uses the next Friday date and next `R#` code, and avoids repeating a recently shipped mechanism.

### Step 2: Pitch Gags (Gate)
For each pitch candidate, evaluate in working memory:

```text
Candidate: [Working title]
Theme: [R-T# from reference.md]
Corporate Mandate: [What management announces]
Literal Void: [The visual reality or loop in the room]
Forensic Note: [What Dawg Raymond writes in his notepad]
Visual Centerpiece: [Dominant prop: screen, whiteboard, flyer, basket]
Cast: [Cow manager, hyena, peers]
Decision: PITCH | REVISE
```

Present 2 to 4 clean pitches with:
- Title and Theme ID
- Scene and Visual Centerpiece
- Manager statement / dialogue
- Raymond's notepad line

### Step 3: Generate Nano Banana Art Prompt
Once the user selects a pitch, produce the 1:1 square prompt using the prompt recipe above.

### Step 4: Convert and Scaffolding Bundle
When the user supplies the generated image:
1. Convert to WebP: `cwebp -q 85 <source-image> -o content/cognitive-memetics/raymond/<folder>/<slug>.webp`.
2. Write `index.md` (EN panel).
3. Write `index.es.md` (ES panel with Spanish translation of description).
4. Write `art-brief.txt` (summary of panel for repo reference).
5. Write `linkedin.txt` (fold-first LinkedIn social post).

### Step 5: Verification & Quality Gates
1. Run `go tool task calendar` to update `static/calendar/publish-calendar.json`.
2. Run Spanish gate: `python3 scripts/evaluate_spanish.py --scope site` on `index.es.md`.
3. Check em dashes: Confirm zero instances of U+2014 across all files.
