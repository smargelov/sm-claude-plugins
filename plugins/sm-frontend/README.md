# sm-frontend

**Version:** 0.1.0
**Author:** Sergei Margelov
**License:** MIT

Frontend toolkit for Vue/Nuxt + Vite projects — code organization, refactoring, and tooling helpers.

Scope is intentionally **Vue/Nuxt + Vite + TypeScript**. No React / Next / Remix support, no Tailwind / utility-CSS patterns.

## What's inside

| Skill | Auto-activates when… |
|---|---|
| `organize-vue-script` | You ask to reorganize the `<script setup>` of a Vue 3 SFC, a composable, or a Pinia store ("organize the script", "переструктурируй скрипт", "разложи по блокам"). Groups entities into `COMMON ENTITIES` / feature blocks / `VALIDATION` / `UTILITIES` with strict within-block ordering. Auto-detects type-check / lint / format commands from `package.json`. **Move-only** — never rewrites code, imports, template, or styles. |

## Installation

```bash
/plugin marketplace add smargelov/sm-claude-plugins
/plugin install sm-frontend@sm-claude-plugins
```

Restart Claude Code after installation.

## Configuration

No `userConfig` in v0.1.0 — the only skill auto-detects everything from the target project's `package.json` and lockfile.

## Skill notes

### `organize-vue-script`

- Adapted from the project-local `/organize-script` slash command in `maildoso-ui`.
- Universal: reads `package.json` scripts (`type-check`, `lint`, `format`) and falls back to direct binaries (`vue-tsc`, `tsc`, `eslint`, `oxlint`, `biome`, `prettier`) only if no script matches.
- Detects the package manager from the lockfile (`package-lock.json` / `pnpm-lock.yaml` / `yarn.lock` / `bun.lockb`).
- Pre-check (type check + lint) is mandatory. If pre-check fails, the file is left untouched.
- Post-check (format + type check + lint --fix) is mandatory. On failure, the skill reports it instead of claiming success.
- Strictly preserves logic, names, comments, imports, template, and styles. Only positions change.

## Changelog

See [CHANGELOG.md](./CHANGELOG.md).
