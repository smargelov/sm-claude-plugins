# sm-claude-plugins

Personal Claude Code plugin marketplace by [Sergei Margelov](https://github.com/smargelov) — productivity and developer tools used in day-to-day work.

## Quick start

```bash
# 1. Add this marketplace
/plugin marketplace add smargelov/sm-claude-plugins

# 2. Install plugins
/plugin install sm-product@sm-claude-plugins
/plugin install sm-devtools@sm-claude-plugins
/plugin install sm-frontend@sm-claude-plugins

# 3. Restart Claude Code so plugin manifests load
```

After install, the bundled skills auto-activate based on their YAML `description` triggers. No additional configuration is required — except the optional `obsidian_vault_path` user-config for `sm-product` (path to your Obsidian vault, used by `idea-lab` and `llm-council` to save artifacts).

## Plugins in this marketplace

| Plugin | Skills | Purpose |
|---|---|---|
| [`sm-product`](./plugins/sm-product) | `idea-lab`, `llm-council`, `product-manager` | Product thinking — from raw idea to pressure-tested decision to validated PRD. Saves artifacts to Obsidian. |
| [`sm-devtools`](./plugins/sm-devtools) | `dokploy-deploy`, `ralphex-setup`, `raycast-extensions` | Personal developer tools — Dokploy deploy scaffolding, ralphex config, Raycast extension authoring. |
| [`sm-frontend`](./plugins/sm-frontend) | `organize-vue-script` | Frontend toolkit for Vue/Nuxt + Vite — code organization and refactoring helpers (no React, no Tailwind). |

## Use these skills in Claude Desktop or Cowork

Claude Desktop (chat) and Claude Cowork do not consume `marketplace.json` — they expect ZIP uploads through their UIs. Each tagged release of this repo automatically publishes pre-built ZIPs you can download and upload.

**Where to get the ZIPs:**

- Browse [GitHub Releases](https://github.com/smargelov/sm-claude-plugins/releases). Each release attaches:
  - `dist/plugins/<plugin-name>.zip` — the whole plugin (multiple skills + manifest + userConfig).
  - `dist/skills/<skill-name>.zip` — a single skill, no plugin wrapper.
  - `SHA256SUMS.txt` — verify integrity before uploading.

**Where to upload:**

| Target | Upload | Use |
|---|---|---|
| **Claude Desktop, chat mode** | Settings → Capabilities → Skills → Upload skill | individual `<skill-name>.zip` files |
| **Claude Cowork, Skills tab** | Cowork → Customize → Skills → `+` → Create skill → Upload | individual `<skill-name>.zip` files |
| **Claude Cowork, Browse plugins** | Cowork → Customize → Browse plugins → Upload custom plugin | whole `<plugin-name>.zip` (Pro/Max plans). For organization-wide rollout via private GitHub sync, you need a Team or Enterprise plan with a private mirror of this repo. |

When this repo is updated, re-download the new ZIPs from the latest release and re-upload — Anthropic does not auto-sync ZIP uploads.

## Local development

To iterate on the marketplace itself without going through GitHub:

```bash
# Add the marketplace from a local path
/plugin marketplace add /Users/sm/code/sm-claude-plugins
/plugin install sm-product@sm-claude-plugins

# Edit a SKILL.md, plugin.json, or marketplace.json
# Restart Claude Code to pick up changes (plugins are cached in ~/.claude/plugins/cache)
/plugin marketplace update sm-claude-plugins
```

The cache lives at `~/.claude/plugins/cache/sm-claude-plugins/` — clearing it forces a re-copy from the source.

## Installation guide for others

See [docs/INSTALLATION.md](./docs/INSTALLATION.md) for full step-by-step instructions, including the `gh auth login` prerequisite for private repositories (this one is public, so no auth required).

## Repository layout

```
sm-claude-plugins/
├── .claude-plugin/
│   └── marketplace.json      # plugin catalog
├── plugins/
│   ├── sm-product/
│   │   ├── .claude-plugin/plugin.json
│   │   ├── skills/{idea-lab,llm-council,product-manager}/
│   │   ├── README.md
│   │   └── CHANGELOG.md
│   ├── sm-devtools/
│   │   ├── .claude-plugin/plugin.json
│   │   ├── skills/{dokploy-deploy,ralphex-setup,raycast-extensions}/
│   │   ├── README.md
│   │   └── CHANGELOG.md
│   └── sm-frontend/
│       ├── .claude-plugin/plugin.json
│       ├── skills/organize-vue-script/
│       ├── README.md
│       └── CHANGELOG.md
├── docs/
│   └── INSTALLATION.md
├── LICENSE
└── README.md
```

## Versioning and releases

All plugins use semantic versioning (`MAJOR.MINOR.PATCH`). Breaking changes bump MAJOR, new skills/features bump MINOR, fixes bump PATCH. See each plugin's `CHANGELOG.md` for history.

Releases are cut by pushing a `v*` tag — for example:

```bash
git tag -a v0.1.0 -m "Release v0.1.0"
git push origin v0.1.0
```

The [build-skill-bundles workflow](./.github/workflows/build-skill-bundles.yml) then validates manifests, builds per-plugin and per-skill ZIPs, and attaches them to a GitHub Release. To test the build without cutting a release, trigger the workflow manually (Actions tab → Build skill bundles → Run workflow) — bundles upload as 30-day workflow artifacts.

## License

MIT — see [LICENSE](./LICENSE).
