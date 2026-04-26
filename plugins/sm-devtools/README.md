# sm-devtools

**Version:** 0.1.0
**Author:** Sergei Margelov
**License:** MIT

Personal developer tools for Claude Code — deployment scaffolding, agentic-coding setup, and macOS launcher extension authoring.

## What's inside

| Skill | Auto-activates when… |
|---|---|
| `dokploy-deploy` | You ask to deploy a project to Dokploy on DigitalOcean ("настрой деплой в докплой", "deploy to DO", "prepare for dokploy"). Generates a Dockerfile, GitHub Actions workflow, and Dokploy setup checklist. |
| `ralphex-setup` | You want to configure [ralphex](https://github.com/umputun/ralphex) — autonomous Claude Code plan execution — for a project ("настрой ralphex", "setup ralphex"). Detects tech stack, generates `.ralphex/config`, custom agents, and an example plan. |
| `raycast-extensions` | You're building Raycast extensions or Script Commands ("Raycast extension for X", "Raycast command"). Covers the full `@raycast/api` surface plus Store publishing. |

## Installation

```bash
/plugin marketplace add smargelov/sm-claude-plugins
/plugin install sm-devtools@sm-claude-plugins
```

Restart Claude Code after installation.

## Configuration

No `userConfig` in v0.1.0 — all skills work out of the box.

## Skill notes

### `dokploy-deploy`

This skill is **personalized to Sergei Margelov's Dokploy server** at `do.smargelov.com`. The `SKILL.md` contains the specific server hostname, MongoDB internal hostname, and SSH alias. If you fork this plugin for your own use, edit `skills/dokploy-deploy/SKILL.md` and the references under `skills/dokploy-deploy/references/` to point at your own infrastructure.

The MongoDB password is **redacted** — see `references/mongo-env.md` for placeholders. Look up your actual values in your Dokploy MongoDB service settings.

A future version may expose Dokploy host, SSH alias, and MongoDB internal hostname through `userConfig` to make the skill universal. Tracked as a backlog item.

### `ralphex-setup`

Requires ralphex installed locally:

```bash
brew install umputun/apps/ralphex
# or
go install github.com/umputun/ralphex/cmd/ralphex@latest
```

The skill scaffolds a `.ralphex/` directory in the target project, detects the tech stack (Vue/Nuxt, NestJS, Go, Python, etc.), and generates project-appropriate review agents.

### `raycast-extensions`

Self-updating reference: the skill explicitly fetches the latest Raycast API changelog before writing extension code. Includes a Store publishing checklist and rejection-reason table.

## Changelog

See [CHANGELOG.md](./CHANGELOG.md).
