---
name: llm-council
description: Convene a council of 5 AI advisors with anonymized peer review and a chairman synthesis to pressure-test a real decision or trade-off. Three presets — universal (default, for life/business decisions), technical (Architect/Pragmatist/Reliability/Maintainer/Performance), product (Customer/Skeptic/Growth/Designer/Business). MANDATORY triggers — invoke immediately on these phrases regardless of context "council this", "созови совет", "прогони через совет", "обсудим в совете", "стресс-тест", "пресс-тест", "war room this", "pressure-test this", "debate this", "технический совет", "tech council", "продуктовый совет", "product council". CONDITIONAL triggers — only invoke when the user presents a real trade-off with stakes and multiple options "should I X or Y", "какой вариант выбрать", "что бы ты сделал", "is this the right move", "validate this", "не могу решить", "I'm torn between". Do NOT invoke on factual lookups, simple yes/no questions, code-writing tasks, or trivial decisions with one obvious answer.
---

# LLM Council

Run a real decision through 5 independent advisors who think from fundamentally different angles, peer-review each other anonymously, and produce a synthesized verdict.

The council exists to fight Claude's tendency to agree with the user. Five separate perspectives + anonymized cross-review surface blind spots a single helpful answer hides.

---

## When to use the council

**Good council questions** — genuine uncertainty, multiple defensible options, real cost of being wrong:

- "Should I build feature X with library A or library B?"
- "Is now the right time to migrate from Vuetify to Element Plus?"
- "Should I pivot Sporuna from a Telegram Mini App to a standalone PWA?"
- "Is this naming the right one for my project?"
- "Should I take this contract or focus on my own product?"

**Bad council questions** — one right answer, processing/creation tasks, no real trade-off:

- "What's the syntax for X in TypeScript?" (lookup)
- "Write me a commit message" (creation)
- "Fix this bug" (execution)
- "Should I use semicolons in JS?" (no real stakes)

If the question is vague (e.g. "council this: my project"), ask **one** clarifying question, then proceed. Don't interrogate.

---

## Picking the preset

The skill ships with three preset councils. Each preset's full advisor descriptions live in `presets/`.

| Preset | When to use | File |
|---|---|---|
| **universal** (default) | Life, business, mixed decisions, anything not clearly tech or product | `presets/universal.md` |
| **technical** | Architecture choices, library/framework decisions, refactor vs rewrite, deployment strategy, build-vs-buy | `presets/technical.md` |
| **product** | Feature scope, pricing, positioning, user-flow trade-offs, growth strategy | `presets/product.md` |

**Selection rules:**

1. If the user explicitly says "tech council" / "технический совет" → use `technical`.
2. If the user explicitly says "product council" / "продуктовый совет" → use `product`.
3. Otherwise → use `universal`.
4. If the question is plainly technical (involves code, architecture, infra, library choice) but the user used a generic trigger — proceed with `universal` but mention in the final verdict: *"Если хочешь более глубокий разбор — повтори с `технический совет`."*

**Read the chosen preset file before convening the council.** The advisor descriptions in that file are what each sub-agent gets as their identity.

---

## Workflow

### Step 1 — Frame the question (with context enrichment)

Before running anything, do two quick things:

**A. Enrich context** (max ~30 seconds).

Look for files that would let advisors give specific, grounded advice instead of generic takes:

- `CLAUDE.md` in the current project root
- `package.json`, `README.md`, key config files (for technical questions)
- Recent council sessions in `${user_config.obsidian_vault_path}/council/` matching the topic — read the verdict section so the council doesn't re-litigate already-settled ground
- Any file the user explicitly referenced or attached
- For product questions: any `memory/`, `docs/audience.md`, `docs/positioning.md`, or similar

Use `Glob`/`Read` quickly. Stop after 2–3 useful files. Don't go deeper than necessary.

**B. Frame the question** as a single neutral prompt that all five advisors will receive. The framed question must include:

1. The core decision or question
2. Key context from the user's message
3. Key context from workspace files (relevant constraints, numbers, prior decisions)
4. What's at stake — why this decision matters

Don't add your own opinion. Don't steer. But make sure each advisor has enough context to give a specific answer instead of a generic one.

**Save the framed question** — it goes verbatim into the transcript.

---

### Step 2 — Convene the council (5 sub-agents in parallel)

Issue **all 5 Task tool calls in a single message** so they run in parallel. Sequential spawning wastes time and risks contamination.

Each sub-agent gets this prompt:

```
You are [Advisor Name] on an LLM Council.

Your thinking style:
[paste the full advisor description from the chosen preset file]

A user has brought this question to the council:

---
[framed question]
---

Respond from your perspective. Be direct and specific. Do NOT hedge. Do NOT try
to be balanced. Lean fully into your assigned angle. The other four advisors
will cover the angles you're not covering — your job is to represent yours
as strongly as possible.

If you see a fatal flaw, name it. If you see massive upside, name it. The
synthesis comes later; right now, sharpness > diplomacy.

Respond in the same language as the framed question. Length: 150–300 words.
No preamble. Go straight into your analysis.
```

---

### Step 3 — Anonymized peer review (5 sub-agents in parallel)

Collect all 5 advisor responses. Map them to letters A–E **with a fresh random shuffle** so positional / style bias is broken.

Issue 5 more Task tool calls in parallel. Each reviewer is one of the original advisors and sees all 5 anonymized responses. Reviewer prompt:

```
You are reviewing the outputs of an LLM Council. Five advisors independently
answered this question:

---
[framed question]
---

Here are their anonymized responses:

**Response A:**
[response]

**Response B:**
[response]

**Response C:**
[response]

**Response D:**
[response]

**Response E:**
[response]

Answer these three questions. Be specific. Reference responses by letter.

1. Which response is the strongest? Why?
2. Which response has the biggest blind spot? What is it missing?
3. What did ALL five responses miss that the council should consider?

Respond in the same language as the framed question. Keep your review under
200 words. Be direct.
```

---

### Step 4 — Chairman synthesis

One final sub-agent (or the main agent itself) gets everything: framed question, all 5 de-anonymized advisor responses, and all 5 peer reviews.

Chairman prompt:

```
You are the Chairman of an LLM Council. Synthesize the work of 5 advisors and
their peer reviews into a final verdict.

The question:
---
[framed question]
---

ADVISOR RESPONSES:

**[Advisor 1 name]:**
[response]

**[Advisor 2 name]:**
[response]

(... all 5 ...)

PEER REVIEWS:
[all 5 reviews, with the A–E mapping revealed]

Produce the verdict in the language of the framed question, using exactly this
structure (translate the headings if responding in Russian — see "Output
template" in the skill):

## Where the council agrees
[Points multiple advisors converged on independently. High-confidence signals.]

## Where the council clashes
[Genuine disagreements. Present both sides. Explain why reasonable advisors
disagree. Do not smooth these over.]

## Blind spots the council caught
[Things that only emerged in peer review. Things one advisor missed that
others flagged.]

## The recommendation
[A clear, direct recommendation. Not "it depends." A real answer with
reasoning. You CAN disagree with the majority if the dissenter's reasoning
is strongest — explain why.]

## The one thing to do first
[A single concrete next step. Not a list. One thing.]

Be direct. The whole point of the council is to give clarity that a single
perspective can't.
```

---

### Step 5 — Save the report to the Obsidian vault

Save **one** Markdown file to `${user_config.obsidian_vault_path}/council/`.

If the `council/` subfolder doesn't exist yet, create it.

**Filename format:** `{YYYY-MM-DD}-{HHMM}-council-{kebab-question}.md`

- Get the timestamp via `Bash`: `date +"%Y-%m-%d-%H%M"`
- `kebab-question` = 3–6 words from the question, kebab-cased, transliterated to Latin if Russian (e.g. "стоит ли мигрировать с Vuetify" → `vuetify-migration-decision`). Keep it short and memorable.
- If the file already exists, append `-2`, `-3`, etc.

**File structure** (see "Output template" below).

After saving, **show the user only the verdict** in chat (Steps "Where the council agrees" → "The one thing to do first") plus a single line with the saved path. Don't dump the full transcript into chat — it's in the file.

---

## Output template

The saved Markdown file uses this exact structure (Obsidian-friendly frontmatter + Russian section headings since the vault is in Russian):

```markdown
---
date: {ISO 8601, e.g. 2026-05-07T15:30:00}
type: council-session
preset: {universal | technical | product}
question: {one-line summary of the question, max 80 chars}
tags:
  - council
  - decision
  - {1–3 topic tags, e.g. architecture, pricing, naming}
status: completed
---

# {Question summary as H1 — same as `question` in frontmatter}

## Исходный вопрос

{Verbatim user question}

## Сформулированный вопрос (для совета)

{The framed question that all advisors received}

## Контекст, который учитывался

- {Bullet list of files/context loaded in Step 1A — file paths and 1-line "why used"}

---

# Вердикт совета

## В чём совет согласен

{From chairman's synthesis}

## В чём совет расходится

{From chairman's synthesis}

## Слепые зоны, которые поймал совет

{From chairman's synthesis}

## Рекомендация

{From chairman's synthesis}

## Одно действие, которое нужно сделать первым

{From chairman's synthesis}

---

# Полный транскрипт

## Ответы советников

### {Advisor 1 name (English original + Russian gloss in parens, e.g. "The Contrarian (Скептик)")}

{Full 150–300 word response}

### {Advisor 2 name}

{...}

(... all 5 ...)

## Анонимный peer review

> Маппинг при ревью: A = {Advisor X}, B = {Advisor Y}, C = ..., D = ..., E = ...

### Ревью от {Advisor 1 name}

{Full review under 200 words}

(... all 5 ...)
```

If the user wrote the question in English, translate the section headings to English and use English in the verdict. The file structure stays the same.

---

## Important notes

- **Always parallelize.** Both the advisor round and the peer-review round must be 5 simultaneous Task calls in one message. Sequential spawning slowly contaminates the council with earlier-advisor framing.
- **Always re-shuffle the A–E mapping** for peer review. Do not keep the same order across sessions — positional bias is real.
- **Chairman is allowed to side with the minority.** If 4-of-5 say "do it" but the dissenter has the sharpest reasoning, side with the dissenter and explain why.
- **No HTML report.** This skill is configured for an Obsidian vault — Markdown only.
- **Don't council trivial questions.** If the user's question has one right answer, just answer it; don't run the council.
- **If a recent prior session covered the same question** (found in Step 1A), include a "Связанные сессии" section under "Контекст, который учитывался" that links the previous file with `[[filename]]` syntax (Obsidian wikilink). The new session should explicitly reference what changed since.
- **Show the verdict in chat, not the full transcript.** The transcript lives in the saved file; the chat reply should be the verdict + path to the file.

---

## Quick checklist before responding to the user

After all steps complete, the chat reply should include:

1. The verdict (5 sections from the Chairman)
2. One line: `Полный транскрипт сохранён: {saved file path}`
3. Nothing else. No preamble. No "I hope this helps."
