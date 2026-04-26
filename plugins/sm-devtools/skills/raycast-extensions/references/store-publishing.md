# Raycast Store Publishing Guide

> Official docs: https://developers.raycast.com/basics/prepare-an-extension-for-store
> and https://developers.raycast.com/basics/publish-an-extension

## Pre-Publish Checklist

### Required

1. **Extension icon** — 512×512 or 1024×1024 PNG in `assets/icon.png`
2. **package.json** is complete:
   - `name` — kebab-case, not namespaced (exception: `@workaround/name`)
   - `title` — human-readable, unique
   - `description` — clear, concise
   - `author` — Raycast Store username
   - `license` — typically MIT
   - All commands have `title`, `description`, `mode`
3. **README.md** — describes what the extension does and how to configure it
4. **Screenshots** — at least 1 in `metadata/` directory
   - Use Raycast's screenshot tool (Store > Take Screenshot)
   - Extension must be in development mode for screenshots
   - Same background for all screenshots
   - No sensitive data visible
5. **Categories** — add `categories` field in package.json (array of strings)
   - Available: "Applications", "Communication", "Data", "Developer Tools",
     "Documentation", "Design Tools", "Finance", "Fun", "Media", "News",
     "Productivity", "Security", "System", "Web", "Other"

### Code Quality

- `npm run build` succeeds without errors
- `npm run lint` passes (uses `@raycast/eslint-config`)
- No `console.log` left in production code (use `captureException` for errors)
- Preferences used for user configuration (API keys, tokens) — never hardcode
- Loading states: always show `isLoading={true}` during async operations
- Empty states: use `EmptyView` with helpful message
- Error handling: use `showToast(Toast.Style.Failure, ...)` for user-facing errors

### UX Guidelines

- Extension name in English (localization not yet supported)
- Actions should have keyboard shortcuts for common operations
- Primary action is first in the ActionPanel
- Use `Action.OpenInBrowser` for external links
- Use `Action.CopyToClipboard` for copyable content
- Avoid downloading external binaries unless from trusted public servers

### Security

- API keys and secrets → use `preferences` with type `password`
- OAuth tokens → use the built-in `OAuth.PKCEClient`
- No external analytics allowed
- Binaries from third-party servers must have integrity checks (hashes)
- No opaque/proprietary binaries

## Publishing Process

### First-Time Setup

1. Fork `https://github.com/raycast/extensions`
2. Clone the fork locally

### Submit Extension

```bash
# From the extensions repo fork
cd extensions
# Create a branch
git checkout -b my-extension
# Copy extension into the repo
cp -r /path/to/my-extension extensions/my-extension
# Commit and push
git add .
git commit -m "Add My Extension"
git push origin my-extension
```

3. Open a Pull Request against `raycast/extensions` main branch
4. Raycast team reviews the PR (usually within a few business days)
5. Once merged, extension appears in the Store

### Updating an Extension

1. Make changes in the fork
2. Bump version in `package.json`
3. Open a new PR with the changes
4. After merge, update is published automatically

### Private Extensions (Teams)

For Raycast Teams (paid):
- Publish to a private organization store
- No public PR needed
- Use `npx ray publish` to publish directly

## Common Rejection Reasons

- Missing or low-quality screenshots
- Hardcoded API keys or credentials
- Missing error handling or loading states
- External analytics or tracking code
- Namespaced package names (use `@workaround/` prefix if required)
- Bundled heavy binary dependencies
- Missing README or poor documentation
- Duplicate of existing Store extension without improvement
