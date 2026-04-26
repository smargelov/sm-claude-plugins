# Installation

This guide covers how to install plugins from the `sm-claude-plugins` marketplace.

## Prerequisites

- [Claude Code](https://docs.claude.com/en/docs/claude-code/overview) installed (`npm install -g @anthropic-ai/claude-code`).
- A GitHub account if you want auto-updates (optional for public marketplaces, see below).

## Add the marketplace

### Option A — From GitHub (recommended)

```bash
/plugin marketplace add smargelov/sm-claude-plugins
```

This is the simplest path. Because the marketplace is public, no authentication is required for browsing or one-time installation.

### Option B — From a local checkout (for development)

If you want to iterate on the marketplace yourself or test before publishing:

```bash
git clone https://github.com/smargelov/sm-claude-plugins.git
/plugin marketplace add ./sm-claude-plugins
```

Local-path marketplaces support faster iteration: edits to `marketplace.json`, `plugin.json`, or skill files take effect after `/plugin marketplace update sm-claude-plugins` and a Claude Code restart.

## Install plugins

```bash
/plugin install sm-product@sm-claude-plugins
/plugin install sm-devtools@sm-claude-plugins
```

After installation, restart Claude Code so the new MCP servers (if any) and skill manifests are loaded.

## Verify installation

```bash
/plugin list
```

You should see both plugins listed with their version (`0.1.0` for the initial release) and `enabled` status. Skills auto-invoke based on their YAML frontmatter `description` triggers — no slash commands are required.

## Configuration

### `sm-product`

The `idea-lab` skill writes to your Obsidian vault. The vault path is provided through the plugin's `userConfig` at install time:

| Key | Type | Default | Description |
|---|---|---|---|
| `obsidian_vault_path` | `directory` | `~/Documents/personal` | Absolute path to your Obsidian vault. The skill creates and updates project notes inside `{vault}/Projects/`. |

If you skip the prompt, the default path is used. To change it later, run `/plugin disable sm-product@sm-claude-plugins` followed by `/plugin enable sm-product@sm-claude-plugins`.

### `sm-devtools`

No `userConfig` in v0.1.0 — all skills work out of the box. The `dokploy-deploy` skill targets a specific personal Dokploy server (see the skill's `SKILL.md` for the configuration table). If you want to point it at a different Dokploy instance, fork this repo and adjust the SKILL.md, or wait for a future version that exposes Dokploy host through `userConfig`.

## Updates

Marketplaces auto-refresh on Claude Code startup. To force-refresh:

```bash
/plugin marketplace update sm-claude-plugins
/plugin update sm-product@sm-claude-plugins
/plugin update sm-devtools@sm-claude-plugins
```

## Private repository note

This marketplace is **public**, so no token is needed. If you fork it as a private repo, Claude Code background auto-updates require a `GITHUB_TOKEN` in your shell environment (see [Claude Code docs on private repositories](https://code.claude.com/docs/en/plugin-marketplaces#private-repositories)). Set up `gh auth login` for interactive use; export `GITHUB_TOKEN=<personal-access-token>` in your `~/.zshrc` for background refresh.

## Uninstall

```bash
/plugin uninstall sm-product@sm-claude-plugins
/plugin uninstall sm-devtools@sm-claude-plugins
/plugin marketplace remove sm-claude-plugins
```

The plugins' persistent data directory (`~/.claude/plugins/data/sm-product-sm-claude-plugins/`, etc.) is deleted automatically unless you pass `--keep-data`.
