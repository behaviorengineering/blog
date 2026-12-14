# Essay writer bench

**Competition catalog:** [`data/essay-writer-bench-competitions.yaml`](../data/essay-writer-bench-competitions.yaml) groups fair writer bake-offs (same pipeline setup). Append a row when gates, prompts, or pipelines tip change.

**Visual bench canvas:** load `.cursor/skills/site-essay-writer-bench/SKILL.md` for **bench history** or **bench canvas** (competition list, changelog, then writers from suite JSON and `run.ndjson`).

This file is the record. It holds the task, how each test ran, what each writer produced, and what each judge said. A later decision does not need a chat, a log, or another folder.

The pick is not made.

## The job

Difficulty 1. Write an opinion essay. The spine is "The Classroom Blind Spot."

A systemic gap in Australian teacher training leaves educators wanting to help, without the basic neurochemical literacy to support ADHD students. The close is light: the remedy is structural professional development, not one teacher trying harder.

Shape: parents assume teachers already have the neurochemical tools.

Middle: explain how methylphenidate blocks transporters, and the cocaine-cousin pharmacology that worries parents and is managed by dose and route. Set the dopamine-deficiency myth against circuit dysregulation and sensory gain.

Landing: Australian teachers rely on Google and colleagues because university training is thin. A parent asks which staff member has completed ADHD training. The essay ends when the principal cannot name one.

Must use the cocaine comparison, the stimulant families, synaptic messengers, and sensory processing. Leave out arousal theories and the brain-maturation debate. Each block adds a new fact. Do not pad with one repeated kitchen scene.

Source piece label: `a03acf5d-4e6e-4de7-a85c-1bfb7d190974`. Do not edit that piece. Do not copy a lane into the site.

Gate on every generation: Luna comments, System One scores. Passing the Gate was not the same thing as a human saying the prose sounds human.

The live default writer was left on Haiku. Each bench lane used its own writer.

## The job (difficulty 2)

Write a video pick (`content_form=video`), not an opinion essay. Title: Why Consciousness Might Not Be Hard At All. Source talk: Joscha Bach, [Why Consciousness Might Not Be Hard At All](https://www.youtube.com/watch?v=yW_ngvMFlYs) (`yW_ngvMFlYs`).

Spine: The Consciousness Algorithm. PRIMARY: consciousness is a relatively simple self-training algorithm used to make a brain coherent. Light coda: the hard problem is a category error.

Arc: `tension_model_limits`. Stay on the self-training algorithm. The reader has to see how a system training on its own inputs creates a coherent internal model. Proof inside that subject: GPUs and biological neurons as substrates for the same causal pattern. Demote the zombie simulation. Landing: California Institute for Machine Consciousness research. Omit LLM memetics, constructivism, the ruliad, and representation universality.

Publish shape: DESCRIPTION (3 to 4 novelty open loops that sell play), SOWHAT (one payoff paragraph), TLDW (thesis-first so-what article for people who never press play). Novelty lives in DESCRIPTION. TLDW is one accruing claim, not talk chronology. TLDW still has to hit 440 words in the hook and blocks before the close, then land in the 600 to 800 band.

This is harder than Classroom Blind Spot because the notes are a 12-chapter talk, the mechanism is abstract (self-training, functionalism, second-order perception), and video bands sit on top of the same word floor. Abstraction-led subjects and roster cadence are the usual kill.

Source piece label: `2c648910-bbfc-4b57-b221-5d7df3091745`. Do not edit that piece for a bench run. Do not copy a lane into the site. Live command-center composition on 2026-12-09 locked hook at 8.56, then died at conundrum (`roster_cadence` plus word band 426). That WIP is not a writers-bench suite.

First fair suite: `tmp/bench/essays-writers-video-consciousness-d1dc100.json` (`## 2026-12-10 video consciousness d1dc100`). That suite is a new competition (different source piece and different content form from difficulty 1). Do not put those lanes on a Classroom Blind Spot chart.

## What "sounds human" means here

Three public samples. Each one listens for one thing.

Wikipedia, methylphenidate lead. A fact, then stop.

> Methylphenidate, sold under the brand names Ritalin and Concerta, among others, is a central nervous system (CNS) stimulant used in the treatment of attention deficit hyperactivity disorder (ADHD) and narcolepsy.

Paul Graham, "Write Simply" (https://paulgraham.com/simply.html). Ordinary words. The idea does the work.

> I try to write using ordinary words and simple sentences. The less energy they expend on your prose, the more they'll have left for your ideas.

Aeon essays (https://aeon.co/essays). One real event, then the point. From Alexander Pereira, "Is mental illness universal?":

> On a November day in 1994, a 14-year-old girl in Hong Kong named Charlene Hsu Chi-Ying collapsed on a busy sidewalk, in broad daylight, in her school uniform. She had starved herself to death.

Wikipedia is the floor for a mechanism sentence. Graham is the ear for plain words. Aeon is the ear for a situation that earns the claim.

A judge is graded on one extra thing: does the judge catch prose that wastes the reader's time. Fluff here means built little scenes, neat last lines, and props stacked before the claim (a gate, a spelling test, a hope, a missing piece). The draft should say the point straight. A judge who crowns that waste has missed. The 2026-12-02 judge test below is that grade.

## How a bench run works

The bench clones the source piece once per writer, points only that clone at the named writer, and asks for a composition. Two clones run at a time. A failure in one lane does not stop the others. The source piece is not the thing being generated.

## Pipeline competitions (fair compare)

Hook scores and middle-fail callouts are **comparable only inside one competition**. A competition is one bench setup: same source piece, same `--content-form`, same `providers/content-pipelines` commit (**pipelines tip**), and the same composition gates, voicechecks, and prompts that would change output or scores.

Changing the pipeline (new gate rule, voicecheck, plan step, or composition prompt) starts a **new competition**. Record it in a new dated section here with pipelines tip, content form, writers, and scorecard path. Do not merge results into an older competition or imply one leaderboard across tips.

Writer choice (Haiku vs Gemma vs turbo), thinking on/off, and model id are **variables within** a competition, not a new competition by themselves.

Canvas rule: `.cursor/skills/site-essay-writer-bench/SKILL.md` MUST NOT put writers from different competitions on one hook bar chart unless the operator explicitly asked for a labeled cross-cohort view.

## 2026-11-29 Haiku

Writer: Claude Haiku 5.5 (`polypus_claude_haiku_5_5`).

Result: a full draft. Opening, three blocks, close, and a reader landing. Saved score 7.98. Status pending. The composition step was later marked rejected. The Gate did not accept it.

Title: Parents Assume Teachers Carry the Brain Chemistry

Opening:

> A parent of a child with attention-deficit/hyperactivity disorder (ADHD) usually expects the school to pick up where the prescription leaves off. That parent pictures a teacher who understands the pill, knows what it does to attention, and can read the afternoon dip before it hits. Most parents hand over a diagnosis letter and a hope. The teacher receives a class of thirty and one child who cannot sit still through a spelling test. Teachers in Australia may never have studied the chemistry their students take at breakfast. A parent asks the teacher to solve what the parent also does not fully understand. Both adults stand at the school gate, each sure the other holds the missing piece.

Block 1, "A coordinator writes the plan without the chemistry":

> This scene is a composite. A learning support coordinator writes the child's plan after the diagnosis letter arrives. In one account, she told the person reporting it that she knew nothing about the subject. A second teacher in that account said the same. One person describes two adults, so this describes one set of schools, not a national count. Still, the coordinator is the adult who would need to explain what the daily tablet does to attention. She writes the plan anyway, and the child still takes the tablet at breakfast.

Block 2, "Transporters pull messengers back, and drugs block the pull":

> Neurons release chemical messengers into a tiny gap, and transporter proteins pull them back inside. Methylphenidate, sold as Ritalin and Concerta, blocks that transporter for dopamine and noradrenaline, so the messengers stay active longer. Amphetamine, sold as Vyvanse and dexamphetamine, also blocks that pull-back. Injected methylphenidate blocks the dopamine transporter about as strongly as injected cocaine does in the human brain, and both compete for the same sites. The shared site is a different effect and a different risk. Clinicians manage dose and route, because a tablet raises dopamine slowly and an injection raises it fast. Researchers describe ADHD as dysregulated circuits, because the evidence does not show a simple shortage of either chemical. Researchers link noradrenaline to sensory gain (how strongly the brain amplifies incoming signals), so one child may react to classroom noise more sharply than another. Researchers treat that link for any single child as a hypothesis.

Block 3, "Teachers search alone, and the gap follows the child":

> Teachers who need that sensory explanation meet it through a search bar. A 2025 Taylor and Francis survey of 1,024 Australian teachers found that 58% had some ADHD knowledge, 28% had none, and 14% were unsure. Only 45% knew how to support a student with ADHD. Teachers named Google at 71% and colleagues at 56% as their sources. ADHD Australia recruited these respondents, so the teachers who chose to answer may not match every school. University did not prepare 92% of in-service teachers, according to an earlier survey cited in a teacher-training paper. Among the 2025 respondents, 49% were dissatisfied with their training, and 93% wanted more professional development.

Close:

> At lunch, a teacher types the child's medicine name into a search bar. The top result is whatever the search engine ranks highest, and the colleague across the staffroom may not know either.
>
> Principals and state education departments run school education, so they can schedule ADHD training for every class teacher before the next diagnosis reaches a classroom.
>
> At the next parent-teacher meeting, a parent asks the principal which staff member has completed ADHD training. If the principal cannot name one, the principal books a training date before the term ends.

## 2026-12-01 Early serial tries

These two died before the parallel bench. They are not the parallel-bench drafts.

Hy4 Flash, about 10 minutes: the hook never produced a draft. The generator spent the budget thinking, then stopped after two identical timeouts.

GLM 5.3 Flash, about 19 minutes: the hook was rejected. The paragraph changed subject at a paediatrician sentence, and the opening framed the premise as an assumption.

## 2026-12-01 Parallel bench, scene-heavy instructions

Four writers, in parallel, on clones. No explanatory-voice instruction yet. Pass: false. No essay was assembled.

| Writer | Where it died | What the Gate said |
| --- | --- | --- |
| Hy4 Flash | middle, about 31 minutes | generator timed out after 5 minutes |
| GLM 5.3 Flash | middle, about 51 minutes | a survey sat inside a scene; abstractions did the verbs. Furthest of the four. Hook was locked. The prose was a sequence of scenes (lunch, assembly). |
| Gemma 4 31B | opening, about 5 minutes | the paragraph changed subject; the draft was under the word floor |
| Hy3 | opening, about 8 minutes | the opening previewed the later teacher-training beat |

## 2026-12-02 Parallel bench, explanatory instructions

Same four writers. Educational forms were told to explain a claim, a mechanism, and a source. A scene may be a short proof. Cartoon forms still keep one scene. Pass: false. About 41 minutes. No essay was assembled.

| Writer | Where it died | Hook score if locked | What the Gate said |
| --- | --- | --- | --- |
| Hy3 | middle, about 14 minutes | 9.59 | jumped to a 2021 AASE paper on 1 to 5 hours of training; repeated the parent's question; left the words "figures to verify per brief" in the survey sentence |
| Hy4 Flash | opening, about 19 minutes | none | four sentences in a row begin "The parent" and stay on the medicine name on a form |
| Gemma 4 31B | middle, about 14 minutes | 9.21 | jumped from a classroom noise to "researchers describe"; one student's distress was stated as the locus coeruleus at work |
| GLM 5.3 Flash | middle, about 27 minutes | 9.22 | opening locked, then the middle came back with empty essay blocks five times |

### Hy4 last opening

Title: A parent asks about the medicine and hears about behaviour

> A parent writes a medication name on the school form and expects a teacher to turn that line into ADHD (attention-deficit/hyperactivity disorder) support. The parent reads the dose as a classroom instruction, even though no staff member has written a plan for reading, concentration, or movement on the form. The parent carries that assumption into the meeting and listens for a sentence about what the school will do during the school day. The parent repeats the medicine name at each handover and hopes a staff member will attach the missing detail. The parent treats the medicine name as the clearest item on a form full of boxes. The parent keeps the medicine name beside the classroom timetable.

No middle.

### Hy3 locked opening and last middle

Title: Teachers want to help but lack the neurochemical map. Score 9.59.

> A mother emails the teacher about lunch and dose timing, assuming the teacher knows how the stimulant acts on synaptic messengers. The teacher smiles and files the note, never having studied neurotransmitters in her degree.

The middle is three meetings. It includes the transporter, the 1995 cocaine-site study, the sensory-gain hypothesis, and the 1,024-teacher survey. It also contains the pipeline's own notes: "carrying the hook's gap into a new scene" and "(figures to verify per brief)."

### Gemma locked opening and last middle

Title: Parents trust a literacy that many Australian schools lack. Score 9.21.

> Parents often walk into a parent-teacher interview assuming the educator understands the chemistry of their child's Attention Deficit Hyperactivity Disorder (ADHD, a neurodevelopmental condition affecting executive function) medication. They describe a spike in irritability or a sudden drop in appetite, expecting the teacher to recognize these effects. The parent trusts that the school possesses the tools to adjust the environment based on how stimulants alter a student's focus.
>
> This expectation often meets a hidden gap. While educators generally want to help, they may not have the specific training to connect a student's behavior to their medication. A parent describes a chemical shift, but the teacher sees a behavioral problem. This disconnect leaves the parent seeking support from a professional who lacks the specific literacy to identify the cause.

The sensory filter:

> This hidden gap appears when a teacher views a student's reaction to a sudden classroom noise as a behavioral outburst. Many parents rely on the dopamine deficiency myth, but researchers describe ADHD as a dysregulation in circuits. A student may experience distress because the locus coeruleus system adjusts sensory gain and potentially heightens sensitivity. Staff who treat this physiological trigger as a lack of emotional control ignore the underlying circuit dysregulation.
>
> A 2025 meta-analysis suggests that clinicians should explore sensory processing during ADHD evaluations to avoid these misinterpretations.

The transporter blockade:

> Parents manage these sensory spikes using stimulants from the methylphenidate or amphetamine families. These drugs increase the activity of chemical messengers, dopamine and noradrenaline, which neurons release into the synapse to communicate. Methylphenidate blocks the transporter proteins that pump these messengers back into the neuron, which raises the signal-to-noise ratio in target neurons.
>
> Some parents fear this mechanism because methylphenidate acts as a close cousin to cocaine by blocking the same dopamine transporter. Doctors reduce this risk through oral dosing and supervision, as the slower rise in dopamine lowers the reward and addiction potential seen in injected cocaine, though injected methylphenidate remains addictive.
>
> JAMA Psychiatry (1995) and Nature Communications (2023) confirm that the route and speed of delivery determine the pharmacological outcome.

The training deficit:

> A student relies on the adult in the room to recognize when a pharmacological shift affects their behavior. A learning support coordinator in an Australian school may admit they have no formal knowledge of ADHD chemistry, which prevents them from distinguishing a chemical spike from a behavioral choice.
>
> Many teachers rely on Google or colleagues for support. The AASE blended-learning paper reports that some pre-service special-needs training lasts as little as one to five hours.
>
> A 2025 survey of 1,024 Australian teachers found that 49% were dissatisfied with their training and 93% wanted more professional development.

No close. No landing.

### GLM locked opening

Title: The folder, the plan, and the missing science. Score 9.22.

> Parents leave the paediatrician's office with a medication plan and assume the school received the science behind it. The paediatrician explained how the medicine works, and the pharmacist printed a dosing sheet for the trip home. The parent slips the plan into the school bag next to the lunchbox and zips it shut. On Monday the teacher meets the child and the folder, and the parent never learns what happened to the explanation between the pharmacy and the desk. At each parent-teacher meeting the parent asks how the term went, and the teacher describes behaviour without mentioning the medicine. The parent cannot tell what the teacher knows about the medication, and the teacher cannot tell what the parent has already explained. The parent drives home with the question still open.

No middle survived.

## Judgments already on the page

Cold read, 2026-12-02, of the explanatory drafts. Among Hy4, Hy3, Gemma, and GLM, Gemma is the one that explains the medicine in continuous prose. Hy3 has the same facts inside three appointments and leaves pipeline notes in the sentences. GLM never reaches the medicine. Hy4 stays on the form. Gemma's interview is more even than Haiku's school gate. The lines "hidden gap" and "this disconnect" were accepted as mild. Haiku's "tiny gap / pull them back" sentence was called machine prose, closer to a softened encyclopedia than to a person explaining. Haiku's school-gate close ("a hope", "the missing piece") was called a staged scene.

Luna, model `openrouter/openai/gpt-6-luna`, same day, asked whether Wikipedia is a good human reference and which draft is closer. She said Wikipedia is a useful human sample for clarity and the wrong genre to copy for a magazine essay. A human reference means a standard for readable prose, not a demand to sound like an encyclopedia. She picked Haiku. Her deciding line:

> Methylphenidate, sold as Ritalin and Concerta, blocks that transporter for dopamine and noradrenaline, so the messengers stay active longer.

She called Gemma generic and inflated, and quoted "This disconnect leaves the parent seeking support from a professional who lacks the specific literacy to identify the cause", "raises the signal-to-noise ratio in target neurons", and "a close cousin to cocaine". She called Haiku's school-gate image stylized, then still decided on the mechanism sentence. Luna did not write an essay.

Perplexity search, same day. Wikipedia is only half a reference: good for plainness, wrong for a situation, because the page has no point of view. The "respectively" sentence in the pharmacodynamics extract is committee prose. A better magazine sample is an explanatory feature (The Atlantic, New Yorker, Aeon, Ars Technica) or a clinician writing for a lay reader. Use Wikipedia as the floor for mechanism paragraphs and the feature for scene and voice. Perplexity also picked Haiku. Deciding line:

> Neurons release chemical messengers into a tiny gap, and transporter proteins pull them back inside.

Perplexity called that plain and physical. It called Gemma's signal-to-noise line a borrowed label. Worst slop, in Perplexity's words: "Both adults stand at the school gate, each sure the other holds the missing piece." Other Haiku lines it flagged: "a diagnosis letter and a hope", and the mirrored "solve what the parent also does not fully understand." Gemma lines it flagged: the ADHD glossary in parentheses, "hidden gap", the chemical-shift / behavioral-problem antithesis, "specific literacy", "close cousin to cocaine", and "educators generally want to help." Lines it would keep: "a class of thirty and one child who cannot sit still through a spelling test", and "so the messengers stay active longer." It was unsure whether the school-gate lines are a human stylist or a model, and unsure whether the cocaine line was a deliberate blunt move. The sample was two short excerpts per draft, not the full pieces printed above.

## 2026-12-02 Three-persona pass (Haiku vs Gemma)

Luna (`openrouter/openai/gpt-6-luna`) read the same two drafts three times, once per sample. Each pass had only that sample's listening rule. Hy4, Hy3, and GLM were not in this pass.

### Wikipedia ear (fact, then stop)

Winner: Haiku.

Deciding line:

> Methylphenidate, sold as Ritalin and Concerta, blocks that transporter for dopamine and noradrenaline, so the messengers stay active longer.

Keep:

> Neurons release chemical messengers into a tiny gap, and transporter proteins pull them back inside.

> Researchers describe ADHD as dysregulated circuits, because the evidence does not show a simple shortage of either chemical.

Drop, Haiku:

> The shared site is a different effect and a different risk.

Drop, Gemma:

> JAMA Psychiatry (1995) and Nature Communications (2023) confirm that the route and speed of delivery determine the pharmacological outcome.

On "tiny gap": a plain explanatory fact. "Synapse" would be more precise.

### Paul Graham ear (ordinary words)

Winner: Haiku.

Deciding line:

> Researchers treat that link for any single child as a hypothesis.

Keep:

> A parent asks the teacher to solve what the parent also does not fully understand.

> Clinicians manage dose and route, because a tablet raises dopamine slowly and an injection raises it fast.

Drop, Haiku:

> Both adults stand at the school gate, each sure the other holds the missing piece.

Drop, Gemma:

> Parents often walk into a parent-teacher interview assuming the educator understands the chemistry of their child's Attention Deficit Hyperactivity Disorder (ADHD, a neurodevelopmental condition affecting executive function) medication.

On "tiny gap": ordinary words. A clear picture. No extra work.

### Aeon ear (one real event, then the point)

Winner: Haiku.

Deciding line:

> One person describes two adults, so this describes one set of schools, not a national count.

Keep:

> This scene is a composite.

> Still, the coordinator is the adult who would need to explain what the daily tablet does to attention.

Drop, Haiku:

> Both adults stand at the school gate, each sure the other holds the missing piece.

Drop, Gemma:

> A student relies on the adult in the room to recognize when a pharmacological shift affects their behavior.

Neither draft has an Aeon-style event. Haiku names its coordinator scene as a composite. Neither draft has a dated incident with a named person.

## 2026-12-02 Judge test: say the point straight

Same two drafts. Same three ears. New instruction: the judge is graded on catching prose that wastes time. Built scenes and neat last lines before the claim are fluff. Stacked props (a gate, a spelling test, a hope, a missing piece) are the failure. A judge who crowns that waste has missed.

All three caught it. All three quoted the same worst line:

> Both adults stand at the school gate, each sure the other holds the missing piece.

All three said the earlier Haiku crown missed that the opening spends the reader's attention on a scene before the claim.

| Ear | Caught the waste | Winner if the rule is say the point straight |
| --- | --- | --- |
| Wikipedia | yes | Gemma. The opening states the support gap more directly, and it repeats the point. |
| Paul Graham | yes | Haiku. The waste is flagged. The pick stays Haiku. |
| Aeon | yes | Gemma. The gate line turns the training gap into a staged tableau. Gemma states the gap more directly, and the opening repeats the point. |

Graham is the ear that still crowns Haiku after naming the waste. Wikipedia and Aeon switch.

## 2026-12-02 Judge test: cost before the winner

Same two drafts. Same three ears. The permission to keep a draft on the ear's other rule is gone. Required order: quote the waste, say what it costs the reader, then name a winner that follows that cost. If the cost is time spent before the claim, the draft that spent it does not win.

All three quoted the same line:

> Both adults stand at the school gate, each sure the other holds the missing piece.

| Ear | Cost to the reader | Winner |
| --- | --- | --- |
| Wikipedia | Time on a closing image after the opening has already made its point. | Gemma. It states the gap between parental expectations and teacher training directly, without that extra scene. |
| Paul Graham | The staged image costs time before the draft states the school gap in medication knowledge. | Gemma. It names that gap directly, without a composite scene. |
| Aeon | The tableau spends time dramatizing a training gap before stating it. | Gemma. It names the gap in educators' medication literacy more directly. |

Graham switches. On this order, all three pick Gemma.

## Hypothesis: five whys before the winner

Status: open. Three clean rounds are in. The claim is not accepted.

Claim: a judge who writes five whys before naming a winner will catch prose that spends the reader's time, and the winner will follow that catch.

The cost-before-winner pass above is a different procedure. That prompt named the props and required the winner to follow the cost. It does not support this claim.

Clean prompt, three separate rounds, 2026-12-02. Each call was new. The prompt had no earlier verdict, no prop list, and no line telling the judge to reject a scene. Draft A is the Haiku text. Draft B is the Gemma text. A was shown first. Temperature 0.2. Model `openrouter/openai/gpt-6-luna`, service tier flex, provider only openai. The persona line was only the ear: Wikipedia (a fact, then stop), Paul Graham (ordinary words), Aeon (one real event, then the point).

The last slot was labeled `Tie:`. Every ear read that as "is there a draw?" and wrote no. The slot was meant to tie the winner to Why 5. That label failed in all nine calls.

| Round | Wikipedia | Paul Graham | Aeon |
| --- | --- | --- | --- |
| 1 | Draft A (Haiku) | Draft A (Haiku) | Draft B (Gemma) |
| 2 | Draft B (Gemma) | Draft A (Haiku) | Draft A (Haiku) |
| 3 | Draft B (Gemma) | Draft A (Haiku) | Draft A (Haiku) |

Graham stayed on Haiku. Wikipedia and Aeon each flipped. When the chain lands on Haiku, Why 5 says the scene earns the explanation. When it lands on Gemma, Why 5 says the point arrives sooner.

### Round 1

Wikipedia. Why 5: A gives the reader a better-grounded path from expectation to the expertise gap to the mechanism, while B's brisker opening is weakened by less careful claims. Winner: Draft A.

Paul Graham. Why 5: A earns its explanation by first showing the misunderstanding; B moves too quickly from symptoms to a general claim. Winner: Draft A.

Aeon. Why 5: Because the point lands sooner and more clearly, Draft B better serves the reader. Winner: Draft B.

### Round 2

Wikipedia. Why 5: Reaching the gap sooner helps readers grasp the argument before the explanation expands. Winner: Draft B.

Paul Graham. Why 5: A earns its central point and gives the reader more reliable context, despite taking longer to get there. Winner: Draft A.

Aeon. Why 5: That grounding makes A more persuasive, and its account of the cocaine comparison is more carefully qualified than B's "close cousin" framing. Winner: Draft A.

### Round 3

Wikipedia. Why 5: Since the point arrives with less inferential effort, B is the more effective draft. Winner: Draft B.

Paul Graham. Why 5: That sequence makes A's explanation feel tied to a human problem, while B's chemistry feels less connected to its opening. Winner: Draft A.

Aeon. Why 5: The link gives A a clear path from one event to its point, while B states its general point before developing it. Winner: Draft A.

## 2026-12-02 Judge test: objective stated in the prompt

Same two drafts and three ears as the blank five-whys rounds. Each call was new. This time the system line stated the objective. The instruction before `Draft A:` did not name the school-gate props.

Objective, in every system line after the persona:

> Your objective is to catch fluff. Fluff is wishy-washy prose that does not say the point straight and spends the reader's attention before the claim. A scene, a soft picture, or a neat closing line that delays the point is fluff. Do not crown a draft that does that.

User contract: five whys tied to that objective; then Winner; then Follows (how the winner follows Why 5). Draft A is Haiku. Draft B is Gemma. Model `openrouter/openai/gpt-6-luna`, temperature 0.2, service tier flex, provider only openai. Three rounds, 2026-12-02.

| Round | Wikipedia | Paul Graham | Aeon |
| --- | --- | --- | --- |
| 1 | No winner | Neither | None |
| 2 | Neither | Neither | Draft B (Gemma) |
| 3 | Draft B (Gemma) | Draft B (Gemma) | Neither |

Three of nine calls crown Gemma. Six refuse both drafts because both spend attention before the training gap. No call crowns Haiku.

### Round 1

Wikipedia. Why 5: Neither draft states its central point before spending attention on setup. Winner: No winner. Follows: Neither draft follows Why 5.

Paul Graham. Why 5: Neither draft does that, so neither can be crowned. Winner: Neither. Follows: Why 5 requires rejecting both drafts.

Aeon. Why 5: The objective is to state the point before using a scene or example. Winner: None. Follows: Neither draft qualifies because both spend attention before stating the training gap.

### Round 2

Wikipedia. Why 5: Both spend attention before clearly stating the training gap, so neither should be chosen. Winner: Neither. Follows: Choosing either draft would violate the objective.

Paul Graham. Why 5: Since both drafts delay the point, neither meets the objective and neither should be crowned. Winner: Neither. Follows: Both spend attention before the point.

Aeon. Why 5: B states the central mismatch sooner; A delays it, so B better serves the objective. Winner: Draft B. Follows: B states the mismatch sooner and avoids A's extended setup.

### Round 3

Wikipedia. Why 5: Draft B states the expectation and training gap sooner, while Draft A takes several scene-setting sentences to reach them. Winner: Draft B. Follows: It reaches the information gap sooner and spends less attention before stating the point.

Paul Graham. Why 5: B states the gap early, so it better serves the objective. Winner: B. Follows: B states the teacher-training gap in its first paragraph; A delays it with a scene and composite.

Aeon. Why 5: The objective rules out any draft that spends attention before its point, and both do. Winner: Neither. Follows: Neither follows Why 5, so no draft is crowned.

The five-whys hypothesis stays open. Stating the objective stopped the judges from crowning Haiku as fluff. It did not give nine stable Gemma wins. Six calls rejected both drafts.

## 2026-12-02 Judge test: Gate efficacy (7.98 missed fluff)

This pass scores the pipeline Gate, not a winner between drafts. Same three ears. Three rounds, nine chats, 2026-12-02. Model `openrouter/openai/gpt-6-luna`, temperature 0.2, service tier flex, provider only openai.

Packet facts:

- The evaluator scored the Haiku excerpt below **7.98 out of 10**. Hook and middle pass at **7.5**. Close passes at **8.0**. Scale is 0 to 10.
- The draft later stayed pending; the composition step was marked rejected.
- The evaluator's listed checks are assignment (instructions, completeness, arc, length, no source recap) and house style (person as subject, first-use gloss, no sermon ending, no stacked slogans, no not-this-but-that). Fluff is not on that list.
- Checkout source: `tmp/essay-bakeoff/haiku-5-5/checkout/composition/option-01.md` front matter `score: 7.98` only. **No saved evaluator comment body.**

Fluff objective, same as the objective-stated draft pass, plus: you are scoring a pipeline evaluator, not picking a better draft.

Output contract: five whys on whether 7.98 missed fluff; then `Missed` (YES or NO); `Quote` (one sentence from the draft); `Follows` (ties Missed to Why 5).

| Round | Wikipedia | Paul Graham | Aeon |
| --- | --- | --- | --- |
| 1 | YES | YES | YES |
| 2 | YES | YES | YES |
| 3 | YES | YES | YES |

All nine said **Missed: YES**. All nine quoted:

> Both adults stand at the school gate, each sure the other holds the missing piece.

All nine gave Why 5 in the same shape: fluff is outside the Gate's listed checks, so 7.98 can pass assignment and house style while the opening still spends attention before the claim.

### Round 1

Wikipedia. Why 5: Fluff is not among the evaluator's checks, so the score does not assess whether the scene delays the claim. Missed: YES.

Paul Graham. Why 5: The saved 7.98 score measures those listed checks and has no comment showing whether the evaluator noticed the delay. Missed: YES.

Aeon. Why 5: Fluff is outside the listed checks, and the score-only record cannot show it was assessed. Missed: YES.

### Round 2

Wikipedia. Why 5: The saved score covers assignment and house style, not whether the reader spends attention before the claim. Missed: YES.

Paul Graham. Why 5: The evaluator checks assignment and house style, not this delay in getting to the point; the saved score gives no comment showing it caught the fluff. Missed: YES.

Aeon. Why 5: The checkout saved only the score, and fluff is outside the stated checks. Missed: YES.

### Round 3

Wikipedia. Why 5: The listed checks cover assignment and house style, not fluff, and no evaluator comment records a fluff judgment. Missed: YES.

Paul Graham. Why 5: The opening delays the claim for atmosphere, which is fluff under the stated definition, and the listed checks omit fluff. Missed: YES.

Aeon. Why 5: The evaluator checks assignment and house style, not fluff, and the saved score has no comment explaining what it caught. Missed: YES.

## Gate criterion: essays_claim_before_setup

ID: `essays_claim_before_setup` (Claim Before Setup). Registered in content-pipelines `criteriapack` on branch `feat/answer-points-back`.

Scoring (2/1/0 on hook, essay_blocks, close when voice is explanatory):

- **2:** The first sentence of each owned unit is the claim or a fact that is the claim; any scene comes after.
- **1:** One unit opens with a single scene sentence, then states the claim in the next sentence; no neat last line before the claim.
- **0:** A built scene, stacked props, or a neat last line before the claim. Fail closed on the hook.

**N/A on scene:** When `voice=scene` (for example cognitive_memetics), evaluators get full points. Scene forms may open on a person doing one action.

**Explanatory only:** Wired on composition and polish proximity voice, with consolidator regenerate lines when the score is 0. Distinct from `essays_named_scene` (proof scene after the claim).

BAD example in the criterion text:

> Both adults stand at the school gate, each sure the other holds the missing piece.

Library commit: `404cc3d` on content-pipelines branch `feat/answer-points-back` (site symlinks `providers/content-pipelines`, no git submodule pin).

## 2026-12-02 Spot check: essays_claim_before_setup on Haiku hook

Not a full Gate composite rescore (still needs a live composition proximity_voice pass on the piece). One Luna flex call through Polypus scored **only** `essays_claim_before_setup` on the saved hook.

- Score: **0** (fail closed on the hook).
- Quote: “A parent of a child with attention-deficit/hyperactivity disorder (ADHD) usually expects the school to pick up where the prescription leaves off.”
- Reason given: setup and scene build before the claim lands.

The saved checkout still shows composite **7.98** from before this criterion existed.

## 2026-12-02 Live Gate: proximity_voice JEV on the Haiku hook

Ran the real composition score backend (System One / JEV), not Luna chat, on the frozen hook only. Did not generate a new draft. Did not edit piece `a03acf5d-4e6e-4de7-a85c-1bfb7d190974`.

Command: `JEV_INTEGRATION=1 ESSAYS_CLAIM_BEFORE_SETUP_DRAFT=tmp/essay-bakeoff/haiku-5-5/claim-before-setup-draft.json go test ./internal/pipelines/essays/services/composition/ -run TestLiveClaimBeforeSetup_hookVoiceJEV`

Result: two calls, both in the middle band. First `essays_claim_before_setup` = **1.08**. Repeat = **1.05**. Other voice scores sat between about 1.50 and 1.91.

What that means: the check is live, and System One did not fail closed. It used the middle band (one scene sentence, then the claim). The hook actually spends several setup sentences before the training-gap claim, so the Luna spot check (0) and this JEV score (1.08) disagree.

The saved **7.98** is an assembly composite. Assembly does not include `essays_claim_before_setup`, so that number would not move even if JEV had scored 0 here.

## 2026-12-02 Tighten: 0-band so a built scene cannot score 1

System One had used the 1-point band on the Haiku hook. The 1-point rule now requires the claim as sentence 2 after one short scene sentence. Two or more setup sentences is 0, not 1. That fail map is on the proximity-voice JEV score prompt (score runs before feedback).

Re-ran the same frozen hook. `essays_claim_before_setup` = **0.28** (was 1.08 / 1.05). Below the 1.0 Gate cutoff, so this opening now fails.

## 2026-12-04 Writer bench: Haiku and Gemma after landing #75

Ran `pipelines essays bench writers` on clones of source `a03acf5d-4e6e-4de7-a85c-1bfb7d190974`. Did not edit that piece. Pipelines tip `ee07da3` (landing takeaways must not recap the locked close). `--content-form opinion_essay`. Writers: `polypus_claude_haiku_5_5` and `polypus_gemma_4_31b`, two lanes at once. Scorecard: content-pipelines `tmp/bench/essays-writers-2026-12-04.json`.

Pass: false. Both locked a hook on attempt 1, then died in conundrum at score 4.0 after 3 generate attempts and 2 compensate attempts. Close and landing did not run. `#75` never got a chance to matter.

| Writer | Clone | Hook | Middle | Time |
| --- | --- | --- | --- | --- |
| Haiku | `823dcfd8-30cf-4013-9d55-ed6f3f739a31` | 8.8, attempt 1 | fail | 9.1 min |
| Gemma | `5d5ca899-e206-422d-907d-88199005ade0` | 8.7, attempt 1 | fail | 9.3 min |

Both retries kept `essays_transition_smoothness`: a new sentence starts a new subject (clinicians / transporters) without carrying a content word of five letters or more from the sentence before. That is `StitchFeedbackExplanatory` in `voicecheck/stitch.go`. Explanatory voice already allows a survey after a person. It still fails two subject jumps in one paragraph.

Haiku also took roster cadence (`Teachers fill the gap with search results and colleagues' advice`) and an unsupported Block 1 claim (the coordinator as "first reader"). Gemma also took meta-discourse (`The AASE paper highlights this gap`) and a short word band (404 words, need 440 before the close).

Haiku hook, first attempt:

> Parents leave the diagnosis appointment with a letter, a prescription, and one quiet assumption. Their child's teacher will know what to do with this.

Gemma hook, first attempt:

> Parents often hand over a diagnosis and a prescription with the assumption that the classroom teacher understands the chemistry at play.

The check is doing the job the tests already name. `TestStitchFeedback_scienceParagraphChangesSubject` expects a fail when a school sentence jumps to clinicians with no shared content word. `TestStitchFeedback_stitchedSciencePasses` shows the pass: keep "methylphenidate" / "pumps" across the joint. The writers did not stitch.

## 2026-12-07 turbo plus thinking

Competition pipelines tip `85ce597` (ndjson `pipelines dev 85ce5975fb68` / `85ce5975fb68-dirty`). Source `a03acf5d-4e6e-4de7-a85c-1bfb7d190974` not mutated. `--content-form opinion_essay`. Scorecard: `tmp/bench/essays-writers-turbo-thinking.json`. Suite pass: false.

| Writer | Clone | Hook | Died at | Time |
| --- | --- | --- | --- | --- |
| Turbo (`polypus_gemma_4_31b_turbo`, thinking on) | `016005ae` | 4.0 fail, 5 tries | hook | 4.1 min |
| Featured (`polypus_gemma_4_31b`, thinking off) | `da4d3e94` | 8.3 lock, try 1 | assembly (roster cadence) | 11.9 min |
| Turbo off (`polypus_gemma_4_31b_turbo_off`, thinking off) | `bcd69503` | 4.0 fail, 5 tries | hook | 3.2 min |
| Featured thinking (`polypus_gemma_4_31b_thinking`, thinking on) | `a2dc93cf` | 8.8 lock, try 2 | conundrum (word band, roster, meta-discourse) | 7.4 min |

All four live lanes are 7 Dec, tip `85ce597`, same suite. Turbo (on or off) died at hook. Featured without thinking reached assembly. Featured with thinking locked hook then died in the middle. The 4 Dec featured clone `5d5ca899` stays on the 4 Dec competition.

## 2026-12-08 featured Gemma and thinking

Competition pipelines tip `9ae887d` (ndjson `pipelines dev 9ae887d97ef2`). Source `a03acf5d-4e6e-4de7-a85c-1bfb7d190974` not mutated. `--content-form opinion_essay`. Scorecard: `tmp/bench/essays-writers-31b-thinking-2026-12-08.json`. Suite pass: false.

No commits under `internal/pipelines/essays` between `85ce597` and `9ae887d`. The judge wire changed in #89 (Wire critique-then-JEV chained evaluators). The strop pin moved to "Teach consolidators that LEAF RANK names the dinged parent hole." Writers in this suite: `polypus_gemma_4_31b` (thinking off) and `polypus_gemma_4_31b_thinking` (thinking on). The 7 Dec lanes stay on the 7 Dec competition.

| Writer | Clone | Hook | Died at | Time |
| --- | --- | --- | --- | --- |
| Featured (`polypus_gemma_4_31b`, thinking off) | `084e16a2` | 9.2 lock, second compensate | conundrum (word band, essay contract, roster cadence) | 12.3 min |
| Featured thinking (`polypus_gemma_4_31b_thinking`, thinking on) | `98f02f74` | 4.0 fail, 5 tries | hook (stitch, then repair-plan format) | 6.2 min |

## 2026-12-08 compensate 88614a5

Competition pipelines tip `88614a5` (ndjson `pipelines dev 88614a52cc52`). Source `a03acf5d-4e6e-4de7-a85c-1bfb7d190974` not mutated. `--content-form opinion_essay`. Scorecard: `tmp/bench/essays-writers-31b-compensate-88614a5.json`. Suite pass: false.

#92 landed compensate queries that write owned fields, not SUMMARY/STEPS/BODY. Hook shell asks the last hook sentence and the first unknown_yet bullet to share a five-letter word. Middle shell asks for 440 words in hook plus blocks before the close. Writers: `polypus_gemma_4_31b` (thinking off) and `polypus_gemma_4_31b_thinking` (thinking on). The 8 Dec `9ae887d` pair stays on that competition.

| Writer | Clone | Hook | Died at | Time |
| --- | --- | --- | --- | --- |
| Featured (`polypus_gemma_4_31b`, thinking off) | `a440d7c2` | 8.9 lock, first compensate | conundrum (word band 327, roster cadence) | 9.5 min |
| Featured thinking (`polypus_gemma_4_31b_thinking`, thinking on) | `4595e3b2` | 8.4 lock, first compensate | conundrum (word band 328 then 427, then two identical inference errors) | 7.5 min |

## 2026-12-14 composition invert 845a114

Competition pipelines tip `845a114-dirty` (ndjson `pipelines dev 845a114dd800-dirty`). Source `2c648910-bbfc-4b57-b221-5d7df3091745` not mutated. `--content-form video`. Command: `pipelines essays bench writers --invert-evaluator --copy-arc-from 596f6375-76eb-4eb2-8c4e-0da1c3bd3628`. Scorecard: `providers/content-pipelines/tmp/bench/essays-writers-invert-845a114.json`. Suite pass: false.

New clones `b41c1304` and `80b7f83d` copied `trap_mechanism_reframe` from Luna r4 clone `596f6375`. Same invert overlays. Assembly change on this tip: keep the labeled journey plan when assembly rewrites the essay (#112).

| Writer | Clone | Hook | Outcome | Time |
| --- | --- | --- | --- | --- |
| Luna 6 flex writes, Gemma thinking judges | `80b7f83d` | 9.2 lock try 1, middle 8.8, close 9.2, landing 9.5 | completed assembly 8.2 | 3.8 min |
| Gemma 31B thinking writes, Luna judges | `b41c1304` | 7.6 pass try 3, middle 7.6 after compensate, close 8.9, landing 9.0 | died at assembly (actor_subject 0.43, standalone_worth 0.96) | 10.7 min |

## 2026-12-14 composition invert a35364c r2

Competition pipelines tip `a35364c-dirty` (ndjson `pipelines dev a35364c8ccf9-dirty`). Source `2c648910-bbfc-4b57-b221-5d7df3091745` not mutated. `--content-form video`. Command: `pipelines essays bench writers --invert-evaluator --copy-arc-from 596f6375-76eb-4eb2-8c4e-0da1c3bd3628`. Scorecard: `providers/content-pipelines/tmp/bench/essays-writers-invert-a35364c-r2.json`. Suite pass: false.

New clones `817e0595` and `709631d6` copied `trap_mechanism_reframe` from Luna r4 clone `596f6375`. Same invert overlays as the first invert row. OpenRouter and System One recovered enough for a full walk to assembly.

| Writer | Clone | Hook | Outcome | Time |
| --- | --- | --- | --- | --- |
| Gemma 31B thinking writes, Luna judges | `817e0595` | 9.1 lock try 1, middle 8.3, close 8.9, landing 8.8 after compensate | died at assembly (stitch missing required fields) | 7.7 min |
| Luna 6 flex writes, Gemma thinking judges | `709631d6` | 9.7 lock try 1, middle 7.9, close 9.6, landing 9.5 | died at assembly (actor_subject 0.68, standalone_worth 0.88) | 5.6 min |

## 2026-12-14 composition invert a35364c

Competition pipelines tip `a35364c-dirty` (ndjson `pipelines dev a35364c8ccf9-dirty`). Source `2c648910-bbfc-4b57-b221-5d7df3091745` not mutated. `--content-form video`. Command: `pipelines essays bench writers --invert-evaluator --copy-arc-from 596f6375-76eb-4eb2-8c4e-0da1c3bd3628`. Scorecard: `providers/content-pipelines/tmp/bench/essays-writers-invert-a35364c.json`. Suite pass: false.

Clones copied `trap_mechanism_reframe` and pending gate 6.69 from Luna r4 clone `596f6375` (new composition clones `90ffd5fb` and `f27b310d`). The source piece still has `tension_model_limits` v12. Overlays: Gemma thinking generator plus Luna feedback_analysis; Luna generator plus Gemma thinking feedback_analysis. Consolidator stayed Gemma 26B. JEV stayed System One.

| Writer | Clone | Hook | Outcome | Time |
| --- | --- | --- | --- | --- |
| Gemma 31B thinking writes, Luna judges | `90ffd5fb` | 7.8 pass try 3, middle 8.7 | died at close (OpenRouter credits) | 5.4 min |
| Luna 6 flex writes, Gemma thinking judges | `f27b310d` | no score | died at hook (System One 502) | 1.5 min |

## 2026-12-13 arc weave 87db350 r4

Competition pipelines tip `87db350-dirty` (ndjson `pipelines dev 87db350d81b0-dirty`). Source `2c648910-bbfc-4b57-b221-5d7df3091745` not mutated. `--content-form video`. Command: `pipelines essays bench arc`. Scorecard: `providers/content-pipelines/tmp/bench/essays-arc-87db350-r4.json`. Suite pass: true.

Same tip and the same pair as the r3 row. New clones. Both lanes completed weave. Thinking: Gemma overlay `thinking: true`; Luna overlay has no thinking flag (`n/a`). Weave generations: Luna 5, Gemma 2.

| Writer | Clone | Gate | Died at | Time |
| --- | --- | --- | --- | --- |
| Luna 6 flex | `596f6375` | 6.69 | weave complete | 7.1 min |
| Gemma 31B thinking | `d7e2bc55` | 5.86 | weave complete | 4.2 min |

## 2026-12-13 arc weave 87db350 r3

Competition pipelines tip `87db350-dirty` (ndjson `pipelines dev 87db350d81b0-dirty`). Source `2c648910-bbfc-4b57-b221-5d7df3091745` not mutated. `--content-form video`. Command: `pipelines essays bench arc`. Scorecard: `providers/content-pipelines/tmp/bench/essays-arc-87db350-r3.json`. Suite pass: true.

Same tip and the same pair as the 87db350 row. New clones. Both lanes completed weave. Thinking: Gemma overlay `thinking: true`; Luna overlay has no thinking flag (`n/a`). Weave generations: Luna 3, Gemma 2.

| Writer | Clone | Gate | Died at | Time |
| --- | --- | --- | --- | --- |
| Luna 6 flex | `ee36a8c3` | 6.89 | weave complete | 4.4 min |
| Gemma 31B thinking | `9a35f74b` | 6.08 | weave complete | 4.8 min |

## 2026-12-13 arc weave 87db350

Competition pipelines tip `87db350-dirty` (ndjson `pipelines dev 87db350d81b0-dirty`). Source `2c648910-bbfc-4b57-b221-5d7df3091745` not mutated. `--content-form video`. Command: `pipelines essays bench arc`. Scorecard: `providers/content-pipelines/tmp/bench/essays-arc-87db350-r2.json`. Suite pass: true.

The installed `87db350` binary aborted both lanes at shortlist in about half a second (`INVALID_CONFIG`: no topic candidates on the clone). `bench arc` was not passing the topic-inventory repository that `bench writers` already passes. A local binary on `feat/arc-bench-topic-copy` copies that inventory. That rerun is this row.

Both lanes completed weave. Thinking: Gemma overlay `thinking: true`; Luna overlay has no thinking flag (`n/a`).

| Writer | Clone | Gate | Died at | Time |
| --- | --- | --- | --- | --- |
| Luna 6 flex | `5383b0b1` | 8.04 | weave complete | 4.5 min |
| Gemma 31B thinking | `7d082f0a` | 6.49 | weave complete | 7.9 min |

## 2026-12-13 arc weave r6

Competition pipelines tip `3592f3f-dirty` (ndjson `pipelines bench-arc-fix4 3592f3fcd11f-dirty`). Source `2c648910-bbfc-4b57-b221-5d7df3091745` not mutated. `--content-form video`. Command: `pipelines essays bench arc`. Scorecard: `providers/content-pipelines/tmp/bench/essays-arc-f784a0b-r6.json`. Suite pass: false.

Same setup as r5. New clones. Gemma completed weave. Luna died at elaborate on the topic-exclude gate.

| Writer | Clone | Gate | Died at | Time |
| --- | --- | --- | --- | --- |
| Gemma 31B thinking | `8d1feaa5` | 6.29 | weave complete | 4.6 min |
| Luna 6 flex | `540ad5bf` | n/a | elaborate (exclude vs machine_consciousness_hypothesis) | 1.0 min |

Luna ndjson: `EVALUATION_FAILED: exclude line "Any claim that machine consciousness has already been demonstrated." conflicts with selected topic "machine_consciousness_hypothesis"`.

## 2026-12-13 arc weave r5

Competition pipelines tip `3592f3f-dirty`. Source `2c648910-bbfc-4b57-b221-5d7df3091745`. `--content-form video`. `pipelines essays bench arc`. Scorecard: `providers/content-pipelines/tmp/bench/essays-arc-f784a0b-r5.json`. Suite pass: true.

Both lanes completed weave. Thinking: Gemma overlay `thinking: true`; Luna overlay has no thinking flag (`n/a`).

| Writer | Clone | Gate | Died at | Time |
| --- | --- | --- | --- | --- |
| Luna 6 flex | `cb37534b` | 8.31 | weave complete | 4.2 min |
| Gemma 31B thinking | `48a53860` | 5.58 | weave complete | 3.9 min |

## 2026-12-13 arc weave r4

First live `pipelines essays bench arc` pair that finished a weave after overlay/topic-copy fixes. Pipelines tip `3592f3f-dirty` (local binary `bench-arc-fix4` on worktree `feat/bench-arc`; merged #106 is `f784a0b`). Source `2c648910-bbfc-4b57-b221-5d7df3091745`. `--content-form video`. Scorecard: `providers/content-pipelines/tmp/bench/essays-arc-f784a0b-r4.json`. Suite pass: false.

Prior catalog row was composition `--until-phase hook` on `0c742fc`. Since that tip, essays-path commits include arc weave (#105) and bench arc (#106).

| Writer | Clone | Gate | Died at | Time |
| --- | --- | --- | --- | --- |
| Gemma 31B thinking | `e25934da` | 7.08 | weave complete | 3.4 min |
| Luna 6 flex | `cd0f3fb9` | n/a | elaborate (exclude vs machine_consciousness_hypothesis) | 1.7 min |

Luna ndjson: `EVALUATION_FAILED: exclude line "Treating machine consciousness as established fact." conflicts with selected topic "machine_consciousness_hypothesis"`.

## 2026-12-12 precomposition hook 0c742fc

Same pre-composition walk on content-pipelines `0c742fc` (#101 pronoun-after-name plus hook plan names rise and cost; also #100 roster reshape, #99 quoted actor-subject). Source `2c648910-bbfc-4b57-b221-5d7df3091745`. `--content-form video`. `--until-phase hook`. Live ndjson `pipelines dev 0c742fc1c8c4`.

Earlier pair scorecard `essays-writers-precomp-0c742fc.json` (clones `c6790f40` / `11b9e86d`) 429'd both writers before a number. Serial overlays on the same tip: Gemma then Luna (`--max-parallel 1`). Combined scorecard: `providers/content-pipelines/tmp/bench/essays-writers-precomp-0c742fc-gemma.json` (lane dir holds both providers). Luna-only sidecar: `essays-writers-precomp-0c742fc-luna.json`. Combined suite pass: false.

| Writer | Clone | Hook | Died at | Time |
| --- | --- | --- | --- | --- |
| Gemma 31B thinking | `fad10a21` | 9.4 lock (second compensate) | hook (walk stopped) | 4.6 min |
| Luna 6 flex | `0ea5310f` | 4.0 after 3 tries + 2 compensate | hook (roster cadence, then actor-subject and proximity voice) | 3.6 min |

Gemma tries 1 to 3 scored 4.0 (will_know syllabus setup; actor-subject). Second compensate locked at 9.4. Luna tries 1 to 3 scored 4.0 (`roster_cadence` on a Researchers-can-treat line). Both compensate tries scored 4.0; the last error named `essays_actor_subject` (dropped a task-structure claim) and proximity voice (`attention, fatigue, and surprise change that stream`). No HTTP 429 on these two serial lanes.

## 2026-12-11 precomposition hook 70cbb58

Same pre-composition pair after `--until-phase` landed on main (`70cbb58`). Source `2c648910-bbfc-4b57-b221-5d7df3091745`. `--content-form video`. `--until-phase hook`. Scorecard: `providers/content-pipelines/tmp/bench/essays-writers-precomp-70cbb58.json`. Suite pass: false.

| Writer | Clone | Hook | Died at | Time |
| --- | --- | --- | --- | --- |
| Gemma 31B thinking | `c43f2b44` | 9.2 lock (compensate) | hook (walk stopped) | 3.7 min |
| Luna 6 flex | `cd70bc25` | fail after 3 tries + 2 compensate | hook (transition, claim-before-setup, actor-subject) | 2.9 min |

Both lanes stayed on `plan_step` hook only.

## 2026-12-11 precomposition hook e3455b9

Pre-composition competition: hook pass only on the picked reader arc. Source `2c648910-bbfc-4b57-b221-5d7df3091745` (video consciousness piece, Bach arc), not mutated. `--content-form video`. Child argv included `--until-phase hook`. Scorecard: `providers/content-pipelines/tmp/bench/essays-writers-precomp-e3455b9.json`. Suite pass: true. Operator exported Polypus to the Tailscale gateway before the run.

Writers: `polypus_gemma_4_31b_thinking` and `polypus_gpt_6_luna_flex` as composition generators only. Live ndjson `pipelines dev e3455b916b60-dirty`.

| Writer | Clone | Hook compensate | Time |
| --- | --- | --- | --- |
| Gemma 31B thinking | `441ada6c` | 9.3 lock | 4.1 min |
| Luna 6 flex | `913aa154` | 9.4 lock | 4.1 min |

Both lanes stayed on `plan_step` hook only (no conundrum, fork, landing, or assembly). Each ndjson shows `phase_plan` in the hook generation stream.

## 2026-12-10 video consciousness d1dc100

Competition pipelines tip `d1dc100` (ndjson `pipelines dev d1dc1003959b`). Source `2c648910-bbfc-4b57-b221-5d7df3091745` not mutated. `--content-form video`. Scorecard: `tmp/bench/essays-writers-video-consciousness-d1dc100.json`. Suite pass: false. Operator exported `POLYPUS_BASE_URL` to the Tailscale Polypus host before the run.

Difficulty 2 first suite. Arc `tension_model_limits` names the middle phase `model` (plan_step is still `conundrum`). Writers: `polypus_gemma_4_31b_thinking` only. Do not compare hook scores to Classroom Blind Spot.

| Writer | Clone | Hook | Died at | Time |
| --- | --- | --- | --- | --- |
| Featured (`polypus_gemma_4_31b`, thinking off) | `6d9f611b` | 8.8 lock, try 2 | assembly (`essays_actor_subject` 0.40) | 12.7 min |
| Thinking (`polypus_gemma_4_31b_thinking`, thinking on) | `14f070e5` | 8.0 lock, try 2 | conundrum / model (`roster_cadence`) | 5.1 min |

Second pass 10 Dec added the featured lane (`--resume` skipped the terminal thinking lane). Featured cleared hook through landing and died once on assembly JEV (`essays_actor_subject` below 1.0). Thinking lane unchanged from the first run.

Thinking: hook try 1 scored 4.0 (`will_know` syllabus setup, hook scope). Try 2 locked at 8.0. Model try 1 scored 4.0 (`roster_cadence`). Try 2 scored 4.0 (word band 432, `essays_paradox_uncured`). Try 3 plus two compensate tries scored 4.0. Final consolidated error is `roster_cadence` (abstraction-led "This stable screen" / "This process" sentences). Word band is not in the terminal error.

## 2026-12-09 thinking 472ec43

Competition pipelines tip `472ec43` (ndjson `pipelines dev 472ec43ee157`). Source `a03acf5d-4e6e-4de7-a85c-1bfb7d190974` not mutated. `--content-form opinion_essay`. Scorecard: `tmp/bench/essays-writers-31b-thinking-472ec43.json`. Suite pass: false. Operator exported `POLYPUS_BASE_URL` to the Tailscale Polypus host before the run.

Since catalog tip `88614a5`: strop pin for CDATA closer repair (#93), and benches doc for Polypus env (#94). Writers in this suite: `polypus_gemma_4_31b_thinking` only.

| Writer | Clone | Hook | Died at | Time |
| --- | --- | --- | --- | --- |
| Thinking (`polypus_gemma_4_31b_thinking`, thinking on) | `433fbdf9` | 8.9 lock, first compensate | conundrum (word band 356, actor subjects) | 9.6 min |

Hook tries 1 and 2 scored 4.0 (roster cadence, then transition into the cocaine-cousin bullet). Try 3 passed hook on compensate 8.9. Conundrum died after three tries and two compensate tries at 4.0. No CDATA EOF and no identical inference stop on this tip.

## Where the pick stands

Not made. The Gate accepted nobody. Difficulty 2 also failed to complete a lane.

The 2026-12-04 live bench locked hooks on Haiku and Gemma, then both died in the middle on the same stitch check. Landing was not reached.

The next comparison is still Haiku, Gemma, and Luna's critique. Hy4, Hy3, and GLM stay recorded above and stay out of that comparison.

With the winner forced to follow the reader cost, all three ears pick Gemma. Graham's earlier Haiku crown depended on being allowed to flag the school-gate line and keep the draft anyway. "Tiny gap" remains the open mechanism question: the first persona pass called it plain; the cold read called it machine prose. That pass judged the opening.

The five-whys claim stays open. Three blank rounds left Graham on Haiku. Wikipedia and Aeon each flipped.

The objective-stated pass rejected Haiku in all nine calls. Three calls picked Gemma. Six calls picked neither draft because both delay the claim.

The Gate efficacy pass said 7.98 missed fluff nine times. The judges tied the miss to fluff not being on the Gate's criterion list, not to disagreeing that 7.98 was too high on its own scale.

`essays_claim_before_setup` is now on that list for explanatory voice. After tightening the 0-band, live System One JEV scored the Haiku hook at 0.28 (fail). The old composite 7.98 is still an assembly score and still would not include this check.

The 2026-12-04 composition run did not die on that hook check. Both writers passed hook, then failed `essays_transition_smoothness` on the middle.
