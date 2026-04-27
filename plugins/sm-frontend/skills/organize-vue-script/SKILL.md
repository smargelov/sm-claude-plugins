---
name: organize-vue-script
description: >
  Reorganize the `<script setup>` section of a Vue 3 SFC, a composable, or a Pinia store
  by grouping entities into logical business blocks with strict within-block ordering.
  Use when the user asks to "organize the script", "переструктурируй скрипт",
  "упорядочь script setup", "разложи по блокам", "structure this composable",
  "clean up the store", "reorganize this Vue file", "group by feature",
  or otherwise wants a Vue/Nuxt file's script section refactored into COMMON ENTITIES /
  feature blocks / VALIDATION / UTILITIES with `// ====== BLOCK NAME ======` comments.
  Also triggers for Pinia stores (composition API style) and standalone composables (.ts)
  that follow the same pattern. Strictly preserves logic, names, comments, imports,
  template, and styles — only positions change.
---

# Organize Vue Script Section

Reorganize the `<script setup>` block of a Vue 3 SFC, a composable, or a Pinia store into business-logic groups, while preserving every line of code, every comment, every import, the template, and the styles. Only positions change.

## When to Use

- User asks to "organize", "structure", "reorganize", "group", or "split into blocks" the script section of a Vue SFC, a composable, or a Pinia store.
- A `<script setup>` (or composable / store body) has grown messy — refs, computeds, watchers, and functions interleaved without grouping.
- The current order violates "declared before used" — e.g. a function used inside a `computed` is declared below it.

## When NOT to Use

- Files outside the Vue/Nuxt stack (React, Svelte, plain Node modules) — out of scope.
- Options API components (`export default { ... }`) — only Composition API / `<script setup>` is supported.
- The user wants to rewrite logic, rename entities, or change behavior — this skill only moves code, never edits it.

## Core Principle

**Move, do not modify.** Reorder entities, add block-comment headers, and that is all. Do not rename, retype, refactor, drop comments, or touch the template / styles.

**Violating "preserve everything" is violating the spirit of the rule.** No "small cleanup along the way".

## Workflow

### Step 1 — Resolve the target file

1. If the user gave a path or `@`-mentioned a file, use it.
2. Otherwise pick the most recently edited Vue/composable/store file from the conversation context.
3. Confirm the file exists and is one of: `.vue` (with `<script setup>`), `.ts`/`.js` composable (`useXxx.ts`), or Pinia store (`defineStore` with composition API).
4. If none of the above, stop and ask the user for an explicit path.

### Step 2 — Detect project tooling (do not assume)

Read the project's `package.json` once and pick the **first matching** command for each role. Never hardcode tool binaries.

| Role | Detection order (use the first that exists) |
|---|---|
| Type check | `npm run type-check` → `npm run typecheck` → `npx vue-tsc --noEmit` → `npx tsc --noEmit` |
| Lint | `npm run lint` → `npm run js-check` → `npx eslint --quiet <file>` → `npx oxlint <file>` → `npx biome lint <file>` |
| Lint autofix | `npm run lint:fix` → `npm run js-check:fix` → `npx eslint --quiet --fix <file>` → `npx biome lint --apply <file>` |
| Format | `npm run format` → `npx prettier --write <file>` → `npx biome format --write <file>` |

Replace `npm` with `pnpm`/`yarn`/`bun` if the project's lockfile says so (`pnpm-lock.yaml`, `yarn.lock`, `bun.lockb`).

If none of these exist, report to the user and ask whether to skip validation or specify commands manually.

### Step 3 — Pre-check (must pass before any change)

Run **type check** and **lint** for the current state of the file. If either fails:

- Report the errors verbatim.
- **Do not modify the file.** The user must fix the errors first; otherwise reorganization may mask the cause.

If both pass → proceed.

### Step 4 — Inventory the script

Identify every entity in the script section:

- Imports (external, internal, type-only)
- `defineModel`, `defineProps`, `defineEmits`, `defineOptions`, `defineSlots`
- Constants and non-reactive variables
- `ref`, `reactive`, `shallowRef`, `shallowReactive`, `useTemplateRef`, `toRef`, `toRefs`
- `computed` (including with getter/setter)
- Functions (arrow preferred — match the project style)
- Lifecycle hooks (`onMounted`, `onBeforeMount`, `onUnmounted`, etc.)
- Watchers (`watch`, `watchEffect`, `watchOnce`, `watchPostEffect`, `watchSyncEffect`)
- `defineExpose`
- For Pinia stores: the `return { ... }` at the end (composition style)

Note dependencies: which functions are called inside which computed/watcher; which refs are read by which functions.

### Step 5 — Plan the blocks

#### Block order (top to bottom)

1. **`COMMON ENTITIES`** — anything used in 2+ feature blocks: `defineModel`/`defineProps`/`defineEmits`/`defineOptions`, shared constants, shared refs, shared computeds, shared helpers.
2. **`<MAIN FEATURE>`** — the primary domain of the file. Block name describes the business intent (e.g. `MAILBOX FORM`, `DOMAINS LIST`, `AUTH FLOW`).
3. **`<SECONDARY FEATURE 1>`**, **`<SECONDARY FEATURE 2>`**, … — isolated sub-features, ordered by importance / call frequency.
4. **`VALIDATION`** (optional) — form/schema validation, only if the file has it.
5. **`UTILITIES`** (optional) — pure local helpers used only inside this file.

If the file is small and has only one feature, a single feature block is fine — do not invent blocks just to have multiple.

#### Within-block order (strict)

1. Constants and non-reactive variables.
2. Reactive primitives: `ref`, `reactive`, `shallowRef`, `shallowReactive`, `useTemplateRef`, `toRef`, `toRefs`.
3. `computed` (including getter/setter).
4. Functions — **declared before any caller** within and across blocks. If function A calls function B, B must come first.
5. Lifecycle hooks (`onMounted`, `onBeforeMount`, …).
6. Watchers (`watch`, `watchEffect`, …).

For Pinia stores, the `return { ... }` (or implicit return for setup stores) stays last, after all blocks.

#### Block headers

Format exactly:

```ts
// ====== BLOCK NAME ======
```

Rules:

- All UPPERCASE, English only.
- Underscores or single spaces between words; keep concise (2–4 words).
- One blank line above and below each block header (except the very first, which has only the blank line below).

### Step 6 — Reorganize

1. Keep the `<template>` and `<style>` sections untouched (Vue SFCs).
2. Inside `<script setup>` (or the composable / store body):
   - Imports stay at the top, exact same order. Do not reorder, do not deduplicate, do not regroup.
   - One blank line after the last import.
   - First block header.
   - Entities in within-block order.
   - Blank line + next block header. Repeat.
3. Preserve every existing inline comment **on the line / block it belongs to**. If a comment described a moved entity, it moves with the entity.
4. Do not introduce new comments other than the block headers. Do not delete any comment.

### Step 7 — Post-check (must pass to declare success)

In order:

1. Run **format** on the file.
2. Run **type check** on the project. If it fails, abort the success message and report the diff between pre-check and post-check.
3. Run **lint with autofix** on the file. If errors remain after autofix, report them.

If any post-check step fails:

- Tell the user the file was modified but failed validation.
- Suggest `git diff <file>` and `git checkout -- <file>` for review/rollback.
- Do not claim success.

### Step 8 — Report

On success, output a compact summary. Use plain ASCII (no emoji) unless the user has already used emoji in this session.

```
Script reorganized: <relative-file-path>

Pre-check: type check OK, lint OK
Blocks created:
  - COMMON ENTITIES (N entities)
  - <FEATURE NAME> (N entities)
  - ...
Post-check: format applied, type check OK, lint OK
```

If the structure was already correct, say so explicitly: "Already organized — only formatting/lint applied." Do not pretend you did work you did not do.

## Critical Constraints

- Never rewrite, rename, or retype any entity.
- Never reorder or modify imports.
- Never edit the `<template>` or `<style>` sections.
- Never delete a comment.
- Function-before-caller is non-negotiable, including across block boundaries.
- Block headers are English only. Code is English only. Communication with the user follows the user's language.

## Common Mistakes

| Mistake | Fix |
|---|---|
| Hardcoding `vue-tsc --noEmit` instead of detecting it | Read `package.json` scripts first; fall back only if nothing matches. |
| Using `npm` when the repo uses `pnpm`/`yarn`/`bun` | Pick the package manager from the lockfile. |
| Splitting a tiny one-feature file into 4 blocks | One block is fine — do not invent structure. |
| Putting a function below the `computed` that calls it | Move the function up; computed depends on it being defined. |
| "Improving" a name or a type while moving | Out of scope. Move-only. Revert. |
| Deleting "useless" comments during reorder | Every comment stays. |
| Declaring success without re-running type check | Post-check is mandatory. Run it. |

## Edge Cases

- **Already organized.** Run pre-check → format → post-check → report "already organized". No moves.
- **Cross-feature shared function.** Promote it to `COMMON ENTITIES`. Do not duplicate.
- **Watcher that touches multiple features.** Place it in the most relevant feature block; if truly cross-cutting, in `COMMON ENTITIES` (last item, after computeds — watchers always go after computeds within their block).
- **`defineExpose`.** Stays near the bottom of `COMMON ENTITIES` (it is part of the public surface, not a feature).
- **Pinia store with both state and getters interleaved.** Treat getters as `computed` for ordering. The return object goes after all blocks.

## Red Flags — STOP

If you find yourself doing any of these, undo and start the step over:

- Rewriting an arrow function as a `function` declaration "for hoisting".
- Combining two `ref`s into a `reactive`.
- Adding a JSDoc that was not there.
- Reordering imports because "alphabetical is nicer".
- Skipping the pre-check because "it is obviously fine".
- Skipping the post-check because "the diff looks small".

All of these mean: revert the file, re-read this skill, start over.
