---
name: ralphex-setup
description: This skill should be used when the user wants to configure ralphex (autonomous Claude Code plan execution tool) for a project. Triggers include phrases like "настрой ralphex", "setup ralphex", "configure ralphex", "add ralphex to project", "подключить ralphex", "ralphex для проекта", or any request to set up autonomous plan execution, multi-agent code review, or the ralph loop for a specific codebase. Also triggers when the user mentions creating ralphex agents, prompts, config, or plans for a project. Works for both existing projects (analyzes structure and generates config) and new projects (creates directory in ~/code and scaffolds everything).
---

# ralphex Setup Skill

Configure ralphex for autonomous Claude Code plan execution on a specific project. Supports both existing projects (analyze structure, generate config) and new projects (scaffold directory, init git, generate config).

## Prerequisites

- ralphex installed (`brew install umputun/apps/ralphex` or `go install github.com/umputun/ralphex/cmd/ralphex@latest`)
- Claude Code CLI installed (`npm install -g @anthropic-ai/claude-code`)
- Git repository (ralphex requires git for branch management and commits)

## Workflow

### Step 1: Determine Project Type

Ask the user whether this is an existing project or a new project.

**For existing projects:**
1. Ask for the project path (or confirm if mentioned)
2. Scan the project root to detect: package.json, go.mod, pyproject.toml, Cargo.toml, Makefile, Dockerfile, tsconfig.json, .eslintrc, vitest/jest config, CLAUDE.md, existing .ralphex/ directory
3. Read key config files to understand: language, framework, test runner, linter, build tool, package manager

**For new projects:**
1. Ask for the project name
2. Create directory at `~/code/<project-name>`
3. Initialize git repository: `git init && git commit --allow-empty -m "initial commit"`
4. Ask about the tech stack (language, framework, key dependencies)

### Step 2: Gather Configuration

Based on detected (or specified) tech stack, determine the following. Ask the user to confirm/adjust. Use the ask_user_input_v0 tool for structured questions when appropriate.

**Validation commands** (critical — ralphex runs these after every task):
- Detect from project: `npm test`, `go test ./...`, `pytest`, `cargo test`, etc.
- Detect linters: `eslint`, `golangci-lint`, `ruff`, `clippy`, etc.
- Detect type checkers: `tsc --noEmit`, `mypy`, `pyright`, etc.
- If nothing detected, ask the user explicitly

**Execution preferences:**
- Docker isolation: recommend for projects with system dependencies, databases, or when running on a shared machine
- Codex availability: ask if user has codex installed for external review phase
- Max iterations: default 50, suggest lower (20-30) for smaller tasks
- Rate limit handling: recommend `wait_on_limit = 1h` for Pro plan users

**Review agent customization:**
- Based on tech stack, suggest additional domain-specific agents beyond the 5 defaults
- Examples: `typescript-types`, `vue-quality`, `security`, `performance`, `accessibility`, `api-design`
- Ask which additional agents to include
- Load `references/ralphex-config.md` for agent template examples matching the detected stack

**CLAUDE.md presence:**
- If CLAUDE.md exists, note it — Claude Code will use it automatically during ralphex sessions
- If CLAUDE.md is absent, suggest creating one with project conventions, coding standards, and architecture notes (this dramatically improves ralphex quality)

### Step 3: Generate Configuration

Create the `.ralphex/` directory structure in the project root:

```
.ralphex/
├── config
├── agents/
│   └── (custom agents based on tech stack)
└── prompts/
    └── (only if overrides needed)
```

Also create `docs/plans/` (or configured plans_dir) if it doesn't exist.

#### Config file (`.ralphex/config`)

Generate INI config with only non-default values. Always include:
- `plans_dir` if not using default `docs/plans`
- `codex_enabled = false` if user doesn't have codex
- `wait_on_limit` if user is on Pro plan
- `commit_trailer` if user wants attribution
- Custom `claude_args` only if adding model-specific flags

Example minimal config:
```ini
codex_enabled = false
wait_on_limit = 1h
```

#### Custom agents

Only create agents that ADD to the defaults. Do not duplicate the 5 default agents (quality, implementation, testing, simplification, documentation) unless modifying them.

Agent file format — plain text instructions for what to check. Each agent file is a `.txt` file in `.ralphex/agents/`. Keep instructions focused and specific to the project's tech stack.

Comment syntax: lines starting with `#` are stripped when loaded.

Example for a Vue/TypeScript project — create `.ralphex/agents/vue-quality.txt`:
```
# Vue/Nuxt specific quality checks
Check all Vue and TypeScript code changes for:
- Composition API misuse (reactive vs ref, missing unref)
- Props without proper TypeScript typing
- Missing key attributes in v-for loops
- Incorrect use of defineModel(), useTemplateRef() patterns
- SSR/hydration mismatch risks in Nuxt
- Element Plus component usage consistency
```

To use custom agents in reviews, also override the review prompt that references them with `{{agent:name}}` syntax alongside the default agents.

#### Prompt overrides

Only create prompt overrides when necessary:
- Adding custom agents to review phases
- Modifying task execution behavior (e.g., adding pre/post-task steps)
- Language-specific instructions

If custom agents were added, create `.ralphex/prompts/review_first.txt` that includes both default and custom agents via `{{agent:name}}` template syntax.

### Step 4: Update .gitignore

Append ralphex-specific entries to `.gitignore` if not already present:
```
# ralphex
.ralphex/progress/
```

### Step 5: Create Example Plan

Generate an example plan file in `docs/plans/example.md` using the project's actual validation commands as a working template. The plan should demonstrate proper format with `## Validation Commands`, `### Task N:` headers, and `- [ ]` checkboxes.

### Step 6: Summary

After generating all files, present a concise summary:
1. List all created/modified files
2. Show the quick-start command: `cd <project-path> && ralphex docs/plans/example.md`
3. Remind that `ralphex` without arguments uses fzf to select a plan
4. Mention `ralphex --review` for reviewing existing changes without a plan
5. Suggest installing Claude Code slash commands: `/plugin marketplace add umputun/ralphex`

## Important Rules

- Never overwrite existing `.ralphex/` config without asking first
- If `.ralphex/` already exists, show current config and ask what to update
- For monorepos, ralphex runs from repo root — agents and plans should account for the specific package/module
- Always validate that the project has at least one commit before finishing (ralphex requires branches)
- Completed plans directory (`docs/plans/completed/`) is auto-created by ralphex — no need to create it
- Reference `references/ralphex-config.md` for detailed config options and tech-specific agent examples
