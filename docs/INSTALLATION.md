# Installation

This guide covers how to install plugins from the `sm-claude-plugins` marketplace into all supported Claude surfaces.

Three paths are covered separately because each surface has its own install mechanism:

1. [Claude Code (CLI)](#claude-code-cli) — install from the marketplace directly.
2. [Claude Desktop, chat mode](#claude-desktop-chat-mode) — upload individual skill ZIPs.
3. [Claude Cowork](#claude-cowork) — upload either skill ZIPs or whole plugin ZIPs.

## Claude Code (CLI)

### Prerequisites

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

You should see the installed plugins listed with their current version and `enabled` status. Skills auto-invoke based on their YAML frontmatter `description` triggers — no slash commands are required.

## Configuration

### `sm-product`

Two skills in this plugin write to your Obsidian vault — `idea-lab` and `llm-council`. Both share a single vault path provided through the plugin's `userConfig` at install time:

| Key | Type | Default | Description |
|---|---|---|---|
| `obsidian_vault_path` | `directory` | `~/Documents/personal` | Absolute path to your Obsidian vault. `idea-lab` creates and updates project notes inside `{vault}/Projects/`. `llm-council` saves session transcripts (one per decision pressure-tested) to `{vault}/council/`. |

If you skip the prompt, the default path is used. To change it later, run `/plugin disable sm-product@sm-claude-plugins` followed by `/plugin enable sm-product@sm-claude-plugins`.

### `sm-devtools`

No `userConfig` in v0.1.0 — all skills work out of the box. The `dokploy-deploy` skill targets a specific personal Dokploy server (see the skill's `SKILL.md` for the configuration table). If you want to point it at a different Dokploy instance, fork this repo and adjust the SKILL.md, or wait for a future version that exposes Dokploy host through `userConfig`.

## Claude Desktop (chat mode)

Claude Desktop's chat mode does not consume `marketplace.json`. Skills are uploaded as ZIPs and stored in your Anthropic account, scoped to your individual user.

### Get the ZIPs

Download `dist/skills/<skill-name>.zip` files from the [latest GitHub Release](https://github.com/smargelov/sm-claude-plugins/releases/latest). Each release ships one ZIP per skill.

Verify integrity (optional but recommended):

```bash
# Download SHA256SUMS.txt from the same release, then:
sha256sum -c SHA256SUMS.txt
```

### Upload

1. Open Claude Desktop.
2. Settings → Capabilities → Skills → Upload skill.
3. Pick `<skill-name>.zip`. The skill appears in your skills list and can be toggled on or off.

Repeat for each skill you want.

### Updating

Desktop does not auto-sync ZIP uploads. When this repo cuts a new release, re-download the relevant ZIPs and re-upload. Re-uploading a skill with the same `name` overwrites the previous version.

### Note about overlap with Claude Code

Claude Desktop chat mode and Claude Code do not currently share skills via the same filesystem path — even though Claude Code reads `~/.claude/skills/` from disk, Desktop chat-mode skills live in Anthropic's cloud. Uploading the same skill to both surfaces is redundant on disk but expected: the skill content lives in two separate stores.

## Claude Cowork

Cowork is available on Pro, Max, Team, and Enterprise plans. The flow differs slightly depending on whether you upload skills individually or as part of a whole-plugin bundle.

### Option A — individual skills

Best when you only want a subset of a plugin's skills.

1. Download `dist/skills/<skill-name>.zip` from the [latest GitHub Release](https://github.com/smargelov/sm-claude-plugins/releases/latest).
2. Open Claude Desktop → Cowork tab.
3. Customize (left sidebar) → Skills → `+` → Create skill → Upload.
4. Pick the ZIP. The skill appears in your Cowork skills list.

### Option B — whole plugin

Best when you want the full bundle (all skills, plus the plugin's `userConfig` for things like the Obsidian vault path on `sm-product`).

1. Download `dist/plugins/<plugin-name>.zip` from the [latest release](https://github.com/smargelov/sm-claude-plugins/releases/latest).
2. Open Claude Desktop → Cowork tab.
3. Customize → Browse plugins → Upload custom plugin.
4. Pick the ZIP. Cowork stores the plugin locally on your machine and registers all its skills.

On Team/Enterprise plans, an organization owner can also connect a *private* mirror of this repo for automatic GitHub sync — see [Manage Cowork plugins for your organization](https://support.claude.com/en/articles/13837433-manage-claude-cowork-plugins-for-your-organization). Public repos are not supported as organization marketplace sources, so on Pro/Max the manual upload path above is the only option.

### Updating Cowork uploads

Same story as Desktop chat: no auto-sync. Re-download from the latest GitHub Release and re-upload to refresh.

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
