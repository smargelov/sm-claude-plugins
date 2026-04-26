# sm-claude-plugins

Personal Claude Code plugin marketplace by [Sergei Margelov](https://github.com/smargelov) — productivity and developer tools used in day-to-day work.

## Quick start

```bash
# 1. Add this marketplace
/plugin marketplace add smargelov/sm-claude-plugins

# 2. Install plugins
/plugin install sm-product@sm-claude-plugins
/plugin install sm-devtools@sm-claude-plugins

# 3. Restart Claude Code so plugin manifests load
```

After install, the bundled skills auto-activate based on their YAML `description` triggers. No additional configuration is required — except the optional `obsidian_vault_path` user-config for `sm-product` (path to your Obsidian vault, used by the `idea-lab` skill).

## Plugins in this marketplace

| Plugin | Skills | Purpose |
|---|---|---|
| [`sm-product`](./plugins/sm-product) | `idea-lab`, `product-manager` | Product thinking — from raw idea to validated PRD. Saves artifacts to Obsidian. |
| [`sm-devtools`](./plugins/sm-devtools) | `dokploy-deploy`, `ralphex-setup`, `raycast-extensions` | Personal developer tools — Dokploy deploy scaffolding, ralphex config, Raycast extension authoring. |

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
│   │   ├── skills/{idea-lab,product-manager}/
│   │   ├── README.md
│   │   └── CHANGELOG.md
│   └── sm-devtools/
│       ├── .claude-plugin/plugin.json
│       ├── skills/{dokploy-deploy,ralphex-setup,raycast-extensions}/
│       ├── README.md
│       └── CHANGELOG.md
├── docs/
│   └── INSTALLATION.md
├── LICENSE
└── README.md
```

## Versioning

All plugins use semantic versioning (`MAJOR.MINOR.PATCH`). Breaking changes bump MAJOR, new skills/features bump MINOR, fixes bump PATCH. See each plugin's `CHANGELOG.md` for history.

## License

MIT — see [LICENSE](./LICENSE).
