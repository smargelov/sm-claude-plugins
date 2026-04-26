# sm-product

**Version:** 0.1.0
**Author:** Sergei Margelov
**License:** MIT

A product thinking toolkit for Claude Code — from raw idea to validated PRD.

## What's inside

| Skill | Auto-activates when… |
|---|---|
| `idea-lab` | You're brainstorming, exploring, or validating a new project idea ("давай подумаем над проектом", "I have an idea", "side project", "пет-проект"). Saves a structured project canvas, research notes, and action items into your Obsidian vault. |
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
| `obsidian_vault_path` | `directory` | `~/Documents/personal` | No | Absolute path to your Obsidian vault. The `idea-lab` skill creates `{vault}/Projects/{project-name}/` folders with `_canvas.md`, `_research.md`, `_action-items.md`, and dated session notes. |

To change the vault path later: `/plugin disable sm-product@sm-claude-plugins` then `/plugin enable sm-product@sm-claude-plugins`.

## How the skills interact

`idea-lab` and `product-manager` are independent — but they form a natural pipeline:

1. **`idea-lab`** — explore raw idea, build project canvas, identify target audience and value proposition. Output: Obsidian notes.
2. **`product-manager`** — once an idea is validated and you commit to building, formalize the spec. Output: a PRD with user stories and acceptance criteria.

You don't have to use them sequentially. `product-manager` works equally well for features inside an existing product (your day job), while `idea-lab` is best for greenfield brainstorming.

## Customization

`product-manager` can be tailored to a specific project's terminology and tech stack via `references/project-context.md`. Edit that file inside the installed plugin (or fork this repo) to set product name, personas, Jira conventions, and tech stack.

## Changelog

See [CHANGELOG.md](./CHANGELOG.md).
