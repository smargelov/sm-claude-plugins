# Raycast API Reference

> **Self-updating note**: Before using this reference, always run a web search for the latest
> Raycast changelog (`site:developers.raycast.com changelog`) and compare against sections below.
> If new components, hooks, or breaking changes are found, incorporate them into the implementation.
> Official docs: https://developers.raycast.com

## Table of Contents

1. [UI Components](#ui-components)
2. [Actions](#actions)
3. [Form Fields](#form-fields)
4. [Hooks & Utilities](#hooks-and-utilities)
5. [Feedback (Toast, HUD, Alert)](#feedback)
6. [Navigation](#navigation)
7. [Preferences](#preferences)
8. [Storage & Cache](#storage-and-cache)
9. [Clipboard](#clipboard)
10. [OAuth](#oauth)
11. [AI API](#ai-api)
12. [Menu Bar Commands](#menu-bar-commands)
13. [Browser Extension API](#browser-extension-api)
14. [Environment & System](#environment-and-system)
15. [Window Management](#window-management)
16. [Keyboard Shortcuts](#keyboard-shortcuts)
17. [Icons & Images](#icons-and-images)
18. [Colors](#colors)

---

## UI Components

### List

Primary component for displaying searchable, scrollable items.

```tsx
import { List } from "@raycast/api";

<List
  isLoading={boolean}
  searchBarPlaceholder="Search..."
  filtering={true | false | { keepSectionOrder: true }}
  throttle={boolean}
  navigationTitle="Page Title"
  searchBarAccessory={<List.Dropdown ... />}
  pagination={pagination}        // For infinite scroll
  isShowingDetail={boolean}      // Side-by-side detail
>
  <List.EmptyView title="No results" />
  <List.Section title="Group">
    <List.Item
      id="unique"
      title="Item Title"
      subtitle="secondary"
      icon={Icon.Star}
      keywords={["search", "alias"]}
      accessories={[
        { text: "tag" },
        { icon: Icon.Clock, date: new Date() },
        { tag: { value: "status", color: Color.Green } }
      ]}
      detail={<List.Item.Detail markdown="# Details" metadata={...} />}
      actions={<ActionPanel>...</ActionPanel>}
    />
  </List.Section>
</List>
```

Key sub-components:
- `List.Section` — group items with a title
- `List.Item.Detail` — inline detail view (when `isShowingDetail={true}`)
- `List.Item.Detail.Metadata` — structured key-value metadata
- `List.Dropdown` — search bar dropdown filter
- `List.EmptyView` — shown when no items match

### Grid

Image-focused layout with adjustable column count.

```tsx
import { Grid } from "@raycast/api";

<Grid
  columns={4}
  inset={Grid.Inset.Small}
  aspectRatio="3/2"
  fit={Grid.Fit.Fill}
  isLoading={boolean}
  filtering={true}
  searchBarAccessory={<Grid.Dropdown ... />}
>
  <Grid.Section title="Category">
    <Grid.Item
      content={{ source: "https://...", fallback: Icon.Image }}
      title="Name"
      subtitle="Info"
      keywords={["alias"]}
      actions={<ActionPanel>...</ActionPanel>}
    />
  </Grid.Section>
</Grid>
```

### Detail

Full-screen markdown content with optional metadata sidebar.

```tsx
import { Detail } from "@raycast/api";

<Detail
  isLoading={boolean}
  markdown={markdownString}
  navigationTitle="Title"
  metadata={
    <Detail.Metadata>
      <Detail.Metadata.Label title="Author" text="Name" icon={Icon.Person} />
      <Detail.Metadata.Link title="URL" target="https://..." text="Open" />
      <Detail.Metadata.TagList title="Tags">
        <Detail.Metadata.TagList.Item text="TypeScript" color={Color.Blue} />
      </Detail.Metadata.TagList>
      <Detail.Metadata.Separator />
    </Detail.Metadata>
  }
  actions={<ActionPanel>...</ActionPanel>}
/>
```

### Form

User input with drafts, validation, and various field types.

```tsx
import { Form, ActionPanel, Action, showToast } from "@raycast/api";

<Form
  enableDrafts
  actions={
    <ActionPanel>
      <Action.SubmitForm title="Submit" onSubmit={handleSubmit} />
    </ActionPanel>
  }
>
  <Form.TextField id="name" title="Name" placeholder="Enter name" />
  <Form.TextArea id="desc" title="Description" enableMarkdown />
  <Form.Checkbox id="agree" label="I agree" />
  <Form.Dropdown id="type" title="Type">
    <Form.Dropdown.Item value="a" title="Option A" />
  </Form.Dropdown>
  <Form.DatePicker id="date" title="Due Date" type={Form.DatePicker.Type.Date} />
  <Form.FilePicker id="file" title="Attachment" allowMultipleSelection={false} />
  <Form.TagPicker id="tags" title="Tags">
    <Form.TagPicker.Item value="ts" title="TypeScript" />
  </Form.TagPicker>
  <Form.PasswordField id="secret" title="API Key" />
  <Form.Separator />
  <Form.Description text="Helper text shown inline" />
</Form>
```

Validation pattern:

```tsx
<Form.TextField
  id="email"
  title="Email"
  error={emailError}
  onChange={(v) => setEmailError(validateEmail(v) ? undefined : "Invalid email")}
  onBlur={(e) => {
    if (!e.target.value) setEmailError("Required");
  }}
/>
```

---

## Actions

Built-in actions available in `<ActionPanel>`:

```tsx
import { ActionPanel, Action, Icon } from "@raycast/api";

<ActionPanel>
  <ActionPanel.Section title="Main">
    <Action title="Do Thing" icon={Icon.Star} onAction={handler} shortcut={{ modifiers: ["cmd"], key: "d" }} />
    <Action.OpenInBrowser url="https://..." />
    <Action.CopyToClipboard content="text" />
    <Action.Paste content="text" />
    <Action.Push title="Details" target={<DetailView />} />
    <Action.SubmitForm title="Save" onSubmit={handler} />
    <Action.ShowInFinder path="/path/to/file" />
    <Action.Open title="Open" target="/path" application="com.app" />
    <Action.Trash paths={["/path/to/file"]} />
    <Action.PickDate title="Set Date" onChange={handler} />
    <Action.ToggleQuickLook />
    <Action.CreateSnippet snippet={{ name: "Name", text: "Content" }} />
  </ActionPanel.Section>
  <ActionPanel.Submenu title="More" icon={Icon.Ellipsis}>
    <Action title="Nested" onAction={handler} />
  </ActionPanel.Submenu>
</ActionPanel>
```

Reserved keyboard shortcuts that cannot be used: ⌘K, ⌘W, ⌘Esc.

---

## Hooks and Utilities

From `@raycast/utils` (install separately: `npm i @raycast/utils`):

| Hook | Purpose |
|------|---------|
| `useFetch(url, options)` | SWR-style data fetching with caching |
| `useExec(command, args)` | Execute shell commands reactively |
| `useSQL(dbPath, query)` | Query SQLite databases |
| `useForm(config)` | Form state + validation |
| `useLocalStorage(key, initial)` | Reactive local storage |
| `useCachedState(key, initial)` | Cached state across command runs |
| `useCachedPromise(fn, args)` | Cache async function results |
| `useStreamJSON(url)` | Stream large JSON responses |
| `usePromise(fn, args)` | Async execution with loading state |
| `useFrecencySorting(data)` | Sort by usage frequency |
| `useAutoComplete(items)` | Typeahead suggestions |

`useFetch` example with pagination:

```tsx
const { data, isLoading, pagination } = useFetch(
  (options) => `https://api.example.com/items?page=${options.page}`,
  {
    mapResult(result) {
      return { data: result.items, hasMore: result.hasMore };
    },
    initialData: [],
  }
);

return <List isLoading={isLoading} pagination={pagination}>...</List>;
```

---

## Feedback

### Toast

```tsx
import { showToast, Toast } from "@raycast/api";

await showToast({ style: Toast.Style.Success, title: "Done!" });

// Animated toast with progress
const toast = await showToast({ style: Toast.Style.Animated, title: "Loading..." });
toast.style = Toast.Style.Success;
toast.title = "Complete";
```

### HUD

```tsx
import { showHUD } from "@raycast/api";
await showHUD("✅ Copied to clipboard");
```

### Alert (confirmation dialog)

```tsx
import { confirmAlert, Alert } from "@raycast/api";

const confirmed = await confirmAlert({
  title: "Delete item?",
  message: "This cannot be undone",
  primaryAction: { title: "Delete", style: Alert.ActionStyle.Destructive },
});
```

---

## Navigation

```tsx
import { useNavigation } from "@raycast/api";

const { push, pop } = useNavigation();
push(<NextView />);
pop();
```

Or declaratively via `<Action.Push target={<View />} />`.

---

## Preferences

Defined in `package.json` under `preferences` (extension-level) or `commands[].preferences` (command-level).

Types: `textfield`, `password`, `checkbox`, `dropdown`, `appPicker`, `file`, `directory`.

```tsx
const prefs = getPreferenceValues<{ apiKey: string; theme: string }>();
```

---

## Storage and Cache

### LocalStorage (persistent across sessions)

```tsx
import { LocalStorage } from "@raycast/api";

await LocalStorage.setItem("key", "value");
const val = await LocalStorage.getItem<string>("key");
await LocalStorage.removeItem("key");
await LocalStorage.clear();
const all = await LocalStorage.allItems();
```

### Cache (ephemeral, faster, survives reloads)

```tsx
import { Cache } from "@raycast/api";

const cache = new Cache();
cache.set("key", JSON.stringify(data));
const cached = cache.get("key");
cache.has("key");
cache.remove("key");
```

---

## Clipboard

```tsx
import { Clipboard } from "@raycast/api";

await Clipboard.copy("text");
await Clipboard.copy({ html: "<b>Bold</b>", text: "Bold" });
await Clipboard.paste("text");
const { text } = await Clipboard.read();
const content = await Clipboard.readText();
```

---

## OAuth

For third-party service authentication:

```tsx
import { OAuth } from "@raycast/api";

const client = new OAuth.PKCEClient({
  redirectMethod: OAuth.RedirectMethod.Web,
  providerName: "GitHub",
  providerIcon: "github.png",
  description: "Connect your GitHub account",
});

const authRequest = await client.authorizationRequest({
  endpoint: "https://github.com/login/oauth/authorize",
  clientId: "YOUR_CLIENT_ID",
  scope: "repo user",
});

const { authorizationCode } = await client.authorize(authRequest);
// Exchange code for token via your backend or directly
```

Use `@raycast/utils` OAuth helpers for Google, GitHub, Linear, etc.:

```tsx
import { OAuthService } from "@raycast/utils";

const github = OAuthService.github({ clientId: "..." });
```

---

## AI API

Requires Raycast Pro subscription. Available models are in the `AI.Model` enum.

```tsx
import { AI } from "@raycast/api";

// Simple prompt
const answer = await AI.ask("What is TypeScript?");

// Streaming
const stream = AI.ask("Explain React hooks", { stream: true });
// Use with <Detail> for progressive rendering

// With model selection
const result = await AI.ask("Summarize", {
  model: AI.Model["Anthropic_Claude_Sonnet"],
  creativity: "low",    // "none" | "low" | "medium" | "high" | "maximum"
});
```

---

## Menu Bar Commands

Set `mode: "menu-bar"` in manifest. Component: `<MenuBarExtra>`.

```tsx
import { MenuBarExtra, Icon } from "@raycast/api";

export default function Command() {
  return (
    <MenuBarExtra icon={Icon.Calendar} tooltip="Events Today">
      <MenuBarExtra.Item title="Meeting at 2pm" onAction={() => {}} />
      <MenuBarExtra.Separator />
      <MenuBarExtra.Submenu title="Tomorrow">
        <MenuBarExtra.Item title="Standup at 10am" />
      </MenuBarExtra.Submenu>
    </MenuBarExtra>
  );
}
```

Background refresh: use `launchCommand` with `LaunchType.Background` or interval preferences.

---

## Browser Extension API

Access browser tabs and page content (requires Raycast Browser Extension installed):

```tsx
import { BrowserExtension } from "@raycast/api";

const tabs = await BrowserExtension.getTabs();
const content = await BrowserExtension.getContent({ format: "markdown" });
```

---

## Environment and System

```tsx
import { environment, getApplications, getDefaultApplication, showInFinder } from "@raycast/api";

environment.isDevelopment;  // boolean
environment.extensionName;  // string
environment.commandName;    // string
environment.assetsPath;     // path to extension's assets/ folder
environment.supportPath;    // writable path for extension data

const apps = await getApplications();
const defaultBrowser = await getDefaultApplication("https://example.com");
```

---

## Window Management

```tsx
import { WindowManagement } from "@raycast/api";

const windows = await WindowManagement.getWindowsOnActiveDesktop();
await WindowManagement.setWindowBounds({ id: windowId, bounds: { x, y, width, height } });
```

---

## Keyboard Shortcuts

```tsx
import { Keyboard } from "@raycast/api";

const shortcut: Keyboard.Shortcut = {
  modifiers: ["cmd", "shift"],  // "cmd" | "ctrl" | "opt" | "shift"
  key: "p",
};
```

---

## Icons and Images

Built-in icons via `Icon` enum (500+ icons):

```tsx
import { Icon, Image } from "@raycast/api";

Icon.Star
Icon.Terminal
Icon.Globe
Icon.Code
// etc.

// Custom images
{ source: "icon.png" }
{ source: Icon.Circle, tintColor: Color.Red }
{ source: { light: "light.png", dark: "dark.png" } }
{ source: "avatar.png", mask: Image.Mask.Circle }
```

---

## Colors

```tsx
import { Color } from "@raycast/api";

Color.Blue
Color.Green
Color.Red
Color.Yellow
Color.Orange
Color.Purple
Color.Magenta
Color.PrimaryText
Color.SecondaryText
// Dynamic: { light: "#000", dark: "#fff", adjustContrast: true }
```
