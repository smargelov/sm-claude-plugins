# sm-product

**Version:** 0.2.0
**Author:** Sergei Margelov
**License:** MIT

A product thinking toolkit for Claude Code — from raw idea to pressure-tested decision to validated PRD.

## What's inside

| Skill | Auto-activates when… |
|---|---|
| `idea-lab` | You're brainstorming, exploring, or validating a new project idea ("давай подумаем над проектом", "I have an idea", "side project", "пет-проект"). Saves a structured project canvas, research notes, and action items into your Obsidian vault. |
| `llm-council` | You need to pressure-test a real decision or trade-off ("council this", "созови совет", "стресс-тест", "технический совет", "продуктовый совет"). Runs the question through 5 independent advisors with anonymized peer review and a chairman synthesis. Three presets: universal, technical, product. Saves a full transcript to your Obsidian vault. |
| `product-manager` | You need to write a PRD, break a feature into user stories with acceptance criteria, run a JTBD analysis, or build an Impact Map. |

## Installation

```bash
/plugin marketplace add smargelov/sm-claude-plugins
/plugin install sm-product@sm-claude-plugins
```

Restart Claude Code after installation.

## Configuration

This plugin uses Claude Code's `userConfig` mechanism — at enable time you'll be prompted for:

| Key | Type | Default | Required | Description |
|---|---|---|---|---|
| `obsidian_vault_path` | `directory` | `~/Documents/personal` | No | Absolute path to your Obsidian vault. Used by `idea-lab` (creates `{vault}/Projects/{project-name}/` with `_canvas.md`, `_research.md`, `_action-items.md`, and dated session notes) and by `llm-council` (creates `{vault}/council/{YYYY-MM-DD}-{HHMM}-council-{kebab-question}.md` per session). |

To change the vault path later: `/plugin disable sm-product@sm-claude-plugins` then `/plugin enable sm-product@sm-claude-plugins`.

## How the skills interact

The three skills are independent — but they form a natural decision-to-delivery pipeline:

1. **`idea-lab`** — explore raw idea, build project canvas, identify target audience and value proposition. Output: Obsidian notes under `{vault}/Projects/`.
2. **`llm-council`** — when there's a real trade-off to resolve (pricing, scope, naming, architecture choice, "should I pivot or persist"), run the question through 5 advisors with peer review. Output: a single Markdown transcript per session under `{vault}/council/`.
3. **`product-manager`** — once a direction is chosen, formalize the spec. Output: a PRD with user stories and acceptance criteria.

You don't have to use them sequentially. Each one stands on its own:

- `llm-council` is just as useful for personal life decisions, technical architecture choices, or business calls outside any product context.
- `product-manager` works equally well for features inside an existing product (your day job), no `idea-lab` session required.
- `idea-lab` is best for greenfield brainstorming when you don't yet know if there's a product worth building.

## Customization

- **`product-manager`** can be tailored to a specific project's terminology and tech stack via `references/project-context.md` inside the installed skill (or fork this repo).
- **`llm-council`** ships three presets in `presets/` — `universal.md`, `technical.md`, `product.md`. Each file contains the five advisor descriptions for that council; edit them in place to tune the thinking styles, or add a fourth preset by creating `presets/<name>.md` and updating the preset table in `SKILL.md`.

## Changelog

See [CHANGELOG.md](./CHANGELOG.md).
