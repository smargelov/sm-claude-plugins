---
name: raycast-extensions
description: >
  Build Raycast extensions (React + TypeScript) and Script Commands (Bash/Node/Python).
  This skill should be used whenever the user mentions Raycast, Raycast extensions, Raycast commands,
  Raycast Script Commands, or wants to build a macOS launcher extension, a Raycast menu bar command,
  a Raycast form/list/grid/detail view, or any productivity tool for Raycast.
  Also triggers when the user asks about Raycast API, @raycast/api, Raycast Store publishing,
  or wants to automate macOS workflows via Raycast.
  Even if the user just says "make me a Raycast extension" or "Raycast command for X" — use this skill.
---

# Raycast Extensions

Build extensions and Script Commands for Raycast — the macOS productivity launcher.

## When to Use

This skill covers two types of Raycast extensibility:

1. **Extensions** — React + TypeScript apps using `@raycast/api`, rendered as native UI inside Raycast.
2. **Script Commands** — standalone Bash/Node/Python scripts that Raycast indexes and runs.

## Before Starting: Update Knowledge

Raycast API evolves frequently. Before writing any extension code, **always fetch the latest docs**:

```
web_search: "Raycast API changelog site:developers.raycast.com"
web_fetch: https://developers.raycast.com/misc/changelog
```

Compare findings against `references/raycast-api.md` in this skill. If the changelog mentions new components, hooks, or breaking changes not covered in the reference, incorporate them into the implementation.

## Step 0: Check Raycast Store for Existing Extensions

**Before creating any new extension**, search the Raycast Store for existing solutions:

```
web_search: "site:raycast.com/store <keywords describing the desired functionality>"
web_search: "raycast extension <keywords>"
```

Also check the official extensions repository:
```
web_search: "site:github.com/raycast/extensions <keywords>"
```

After reviewing results:

- **If a matching extension exists** — present it to the user with a link (format: `https://raycast.com/<author>/<extension-name>`). Explain what it does, its rating/popularity if available, and ask whether the user wants to install the existing one or still build a custom version.
- **If similar but not exact match** — mention the similar extension(s) and clarify the gap. Propose either extending/contributing to the existing extension or building a new one.
- **If nothing relevant found** — proceed to the development workflow.

This step is mandatory and must not be skipped. It saves time and avoids duplicating work already done by the community.

## Extension Development Workflow

### 1. Scaffold

Raycast provides its own CLI scaffolding. To create a new extension:

```bash
npx create-raycast-extension@latest --name <extension-name> --title "<Display Title>" --type <template>
cd <extension-name>
npm install
npm run dev
```

Available templates: `empty`, `detail`, `form`, `grid`, `list`, `menu-bar`, `no-view`, `typeahead-search`.

The `npm run dev` command starts hot-reloading; the extension appears in Raycast immediately.

### 2. Project Structure

```
my-extension/
├── package.json        # Manifest (Raycast-specific fields + npm standard)
├── tsconfig.json       
├── src/
│   ├── index.tsx       # Default command entry point
│   └── other-cmd.tsx   # Additional commands (one file per command)
├── assets/
│   ├── icon.png        # Extension icon (512×512 or 1024×1024 PNG)
│   └── command-icon.png
└── metadata/
    └── screenshot-1.png  # Store screenshots (optional)
```

### 3. package.json Manifest

Key Raycast-specific fields in `package.json`:

```jsonc
{
  "name": "my-extension",
  "title": "My Extension",
  "description": "What it does",
  "icon": "icon.png",
  "author": "username",
  "license": "MIT",
  "commands": [
    {
      "name": "index",
      "title": "Main Command",
      "subtitle": "My Extension",
      "description": "Does the thing",
      "mode": "view",
      "icon": "command-icon.png",
      "keywords": ["search", "terms"],
      "arguments": [],
      "preferences": []
    }
  ],
  "preferences": [],
  "dependencies": {
    "@raycast/api": "^1.93.0",
    "@raycast/utils": "^1.19.0"
  },
  "devDependencies": {
    "@raycast/eslint-config": "^1.0.11",
    "typescript": "^5.4.0"
  }
}
```

Command modes:
- `view` — renders a React UI (List, Grid, Detail, Form)
- `no-view` — runs logic silently, shows HUD/Toast feedback
- `menu-bar` — persistent icon in macOS menu bar

### 4. Core UI Components

Consult `references/raycast-api.md` for the full component API. Summary:

| Component | Use case |
|-----------|----------|
| `<List>` | Scrollable items with optional search, sections, accessories |
| `<Grid>` | Image-heavy layouts (icons, screenshots, colors) |
| `<Detail>` | Markdown content + metadata sidebar |
| `<Form>` | User input with validation, drafts support |
| `<ActionPanel>` | Context actions attached to items |
| `<MenuBarExtra>` | Menu bar dropdown commands |

Every view component accepts an `<ActionPanel>` for keyboard-driven actions.

### 5. Common Patterns

#### Data Fetching

Use `useFetch` from `@raycast/utils`:

```tsx
import { List } from "@raycast/api";
import { useFetch } from "@raycast/utils";

export default function Command() {
  const { data, isLoading } = useFetch<Item[]>("https://api.example.com/items");
  return (
    <List isLoading={isLoading}>
      {data?.map((item) => (
        <List.Item key={item.id} title={item.name} />
      ))}
    </List>
  );
}
```

#### Preferences & Arguments

```tsx
import { getPreferenceValues, LaunchProps } from "@raycast/api";

interface Prefs { apiKey: string; baseUrl: string; }
interface Args { query: string; }

export default function Command(props: LaunchProps<{ arguments: Args }>) {
  const prefs = getPreferenceValues<Prefs>();
  const { query } = props.arguments;
  // ...
}
```

#### No-View Commands (silent actions)

```tsx
import { showHUD, Clipboard } from "@raycast/api";

export default async function Command() {
  const result = await doSomething();
  await Clipboard.copy(result);
  await showHUD("Copied!");
}
```

#### Local Storage

```tsx
import { LocalStorage } from "@raycast/api";

await LocalStorage.setItem("key", JSON.stringify(value));
const raw = await LocalStorage.getItem<string>("key");
const data = raw ? JSON.parse(raw) : defaultValue;
```

#### Menu Bar Commands

```tsx
import { MenuBarExtra, open } from "@raycast/api";

export default function MenuBar() {
  return (
    <MenuBarExtra icon="icon.png" tooltip="My Menu">
      <MenuBarExtra.Item title="Open Dashboard" onAction={() => open("https://...")} />
      <MenuBarExtra.Separator />
      <MenuBarExtra.Item title="Refresh" onAction={refresh} />
    </MenuBarExtra>
  );
}
```

#### OAuth Authentication

For services requiring OAuth (GitHub, Google, etc.), use the built-in OAuth API. Refer to `references/raycast-api.md` section "OAuth" for the full pattern.

### 6. AI Extensions

Raycast supports AI-powered extensions via the `AI` API (requires Raycast Pro):

```tsx
import { AI } from "@raycast/api";

const result = await AI.ask("Summarize this text: ...", {
  model: AI.Model["OpenAI_GPT4o"],
  creativity: "medium",
});
```

Always check `references/raycast-api.md` for the current list of available models.

### 7. Debugging

- `npm run dev` enables hot-reload + error overlay in Raycast
- Use `console.log()` — output appears in the Raycast dev console (⌘⇧D in Raycast)
- `captureException(error)` sends error reports to the dev hub
- Extension Diagnostics: Raycast > Extensions > Manage Extensions > Diagnostics

### 8. Testing Before Publish

```bash
npm run build     # Verify TypeScript compiles
npm run lint      # Check ESLint rules (Raycast eslint config)
npm run fix-lint  # Auto-fix lint issues
```

## Script Commands

For simpler automation that doesn't need UI:

```bash
#!/bin/bash

# Required Raycast Metadata:
# @raycast.schemaVersion 1
# @raycast.title My Script
# @raycast.mode compact
# @raycast.packageName Utils

# Optional:
# @raycast.icon 🔧
# @raycast.argument1 { "type": "text", "placeholder": "Input" }
# @raycast.needsConfirmation true

echo "Result: $1"
```

Script modes: `compact` (single-line result), `fullOutput` (terminal-style), `silent` (no output), `inline` (updates in-place, good for live info).

To install: place the script in a directory, then add that directory via Raycast > Extensions > Add Script Directory.

Node.js Script Commands use the same metadata format in comments:

```js
#!/usr/bin/env node

// @raycast.schemaVersion 1
// @raycast.title Fetch Price
// @raycast.mode compact

const https = require('https');
// ...
```

## Installation & Distribution Guide

When explaining to users how to install an extension:

### Local Development
1. Clone or create the extension directory
2. `cd <extension-dir> && npm install`
3. `npm run dev` — extension appears in Raycast
4. ⌃C to stop dev mode; extension remains available

### From Raycast Store
1. Open Raycast
2. Type the extension name or browse the Store
3. Click "Install"

### For Store Publishing
Consult `references/store-publishing.md` for the full checklist and review process.

## Key References

- `references/raycast-api.md` — UI components, hooks, utilities, API modules
- `references/store-publishing.md` — Store preparation, review guidelines, publishing flow

When implementing features involving specific API areas (OAuth, AI, Browser Extension, Window Management), load and consult the corresponding section in `references/raycast-api.md` before writing code.
