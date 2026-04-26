# ralphex Configuration Reference

## Config File Format (INI)

Located at `.ralphex/config` (project-level) or `~/.config/ralphex/config` (global).
Priority: CLI flags > local `.ralphex/config` > global `~/.config/ralphex/config` > embedded defaults.

### Core Options

```ini
# Claude Code command and arguments
claude_command = claude
claude_args = --dangerously-skip-permissions --output-format stream-json --verbose

# Codex (external review)
codex_enabled = true
codex_command = codex
codex_model = gpt-5.2-codex
codex_reasoning_effort = xhigh
codex_timeout_ms = 3600000
codex_sandbox = read-only

# Custom external review (alternative to codex)
external_review_tool = custom
custom_review_script = /path/to/script.sh

# Execution
iteration_delay_ms = 2000
task_retry_count = 1
plans_dir = docs/plans
max_iterations = 50

# Timeouts
session_timeout = 0
idle_timeout = 0

# Rate limiting
wait_on_limit = 0

# Git
commit_trailer = Co-authored-by: ralphex <noreply@ralphex.com>
vcs_command = git
```

## Directory Structure

```
.ralphex/
├── config              # project-level config (INI)
├── prompts/            # project-level prompt overrides
│   ├── task.txt        # task execution prompt
│   ├── review_first.txt   # first review (5 agents by default)
│   ├── review_second.txt  # second review (2 agents)
│   └── codex.txt          # codex review prompt
├── agents/             # project-level agent overrides (*.txt)
│   ├── quality.txt
│   ├── implementation.txt
│   ├── testing.txt
│   ├── simplification.txt
│   └── documentation.txt
└── progress/           # auto-created, execution logs
```

For agents: per-file fallback: local `.ralphex/agents/` → global `~/.config/ralphex/agents/` → embedded defaults. Override one agent without copying all others.

## Default Review Agents

| Agent | Phases | Purpose |
|-------|--------|---------|
| quality | 1st & 2nd | bugs, security issues, race conditions |
| implementation | 1st & 2nd | verifies code achieves stated goals |
| testing | 1st only | test coverage and quality |
| simplification | 1st only | detects over-engineering |
| documentation | 1st only | checks if docs need updates |

## Plan File Format

```markdown
# Plan: Feature Name

## Overview
Brief description of what this plan implements.

## Validation Commands
- `npm test`
- `npm run lint`
- `npm run type-check`

### Task 1: Description
- [ ] Subtask one
- [ ] Subtask two
- [ ] Add tests
- [ ] Mark completed

### Task 2: Description
- [ ] Subtask one
- [ ] Add tests
- [ ] Mark completed
```

Requirements:
- Task headers: `### Task N:` or `### Iteration N:`
- Checkboxes: `- [ ]` (incomplete), `- [x]` (completed)
- Include `## Validation Commands` with test/lint commands
- Place plans in `docs/plans/` (or configured `plans_dir`)

## Agent Template Syntax

Reference agents in prompt files: `{{agent:name}}` expands to Task tool instructions.

```
Launch the following review agents in parallel:
{{agent:quality}}
{{agent:implementation}}
{{agent:custom-security}}
```

## Tech-Stack Specific Agent Examples

### TypeScript/JavaScript
```
# typescript-types agent
Check all TypeScript code for:
- strict null checks violations
- any types that should be narrowed
- missing return types on exported functions
- incorrect generic constraints
- proper use of discriminated unions
```

### Python
```
# python-quality agent
Check Python code for:
- type hint completeness (PEP 484/544)
- async/await correctness
- proper exception handling (no bare except)
- f-string vs format consistency
- import ordering (PEP 8)
```

### Go
```
# go-quality agent
Check Go code for:
- error handling (no ignored errors)
- goroutine leak potential
- proper context propagation
- interface compliance
- race condition susceptibility
```

### Vue/Nuxt
```
# vue-quality agent
Check Vue/Nuxt code for:
- Composition API best practices
- proper ref/reactive usage
- missing key attributes in v-for
- component prop validation
- proper lifecycle hook usage
- SSR compatibility issues
```

### Feature-Sliced Design (FSD)
```
# fsd-architecture agent
Check all code changes for Feature-Sliced Design compliance:
- layer violations: app → processes → pages → widgets → features → entities → shared (imports must go top-down only, never upward)
- cross-slice imports within the same layer (features importing from other features, entities from other entities) — only allowed through public API re-exports
- every slice must expose public API via index.ts barrel file; direct imports into slice internals (e.g. features/auth/model/store.ts) are forbidden
- segments structure within slices: ui/, model/, api/, lib/, config/ — no custom segment names
- shared/ layer must not contain business logic; only reusable utilities, UI kit, API client, types, constants
- pages must not contain business logic — delegate to features/entities
- widgets must only compose features and entities, not implement business logic
- proper colocation: component styles, tests, and types live next to their component, not in separate global directories
```

### NestJS
```
# nestjs-quality agent
Check all NestJS code changes for:
- proper dependency injection: services injected via constructor, no manual instantiation with new
- module boundaries: every provider must be declared in exactly one module; shared providers exported properly
- decorator correctness: @Injectable(), @Controller(), @Module() applied to correct classes; guards/interceptors/pipes registered in proper scope (global vs route vs method)
- DTO validation: all DTOs use class-validator decorators; @UsePipes(ValidationPipe) or global validation pipe enabled; no raw request body usage without validation
- exception handling: business errors use proper HttpException subclasses or custom exception filters; no throwing plain Error objects
- async patterns: all async service methods return Promises; no fire-and-forget without proper error handling; queue jobs (BullMQ) have proper error/retry configuration
- circular dependency detection: no circular imports between modules; use forwardRef() only when unavoidable and document why
- configuration: environment variables accessed via ConfigService, not process.env directly; all config validated with Joi/class-validator schema
- testing: unit tests mock dependencies via Test.createTestingModule; e2e tests use proper app initialization and teardown
```

### Telegram Bot (Grammy.js / Node.js)
```
# telegram-bot agent
Check all Telegram bot code changes for:
- middleware chain correctness: error handling middleware registered first; session middleware before handlers that use session; composer hierarchy matches command grouping
- context type safety: custom context types properly extend base Context; session data interface defined and used consistently; ctx.session accessed only after session middleware
- conversation/scene management: conversation entry points registered; proper use of conversation.wait() / conversation.form(); no dangling conversation state on errors
- command handler completeness: all registered commands listed in bot.api.setMyCommands(); help text matches actual available commands
- error handling: bot.catch() registered for global errors; individual handler try/catch for operations that can fail (API calls, DB queries); user-facing error messages are informative
- inline keyboard callback safety: callback_data within 64-byte limit; callback query always answered with ctx.answerCallbackQuery(); stale callback handlers don't crash
- rate limiting awareness: no unbounded loops calling Telegram API; bulk message sending uses delays; proper retry logic for 429 errors
- webhook vs polling: consistent mode usage; webhook URL validated; proper graceful shutdown with bot.stop()
- message formatting: proper Markdown/HTML escaping; message length within 4096 char limit; proper handling of media groups
```

### MongoDB / Mongoose
```
# mongodb-quality agent
Check all MongoDB/Mongoose code changes for:
- schema design: proper use of references vs embedding; no unbounded arrays that can grow indefinitely; discriminators used for polymorphic documents instead of loose schemas
- index coverage: queries that filter/sort must have supporting indexes; compound index field order matches query patterns (equality → sort → range); no index intersection reliance for hot queries; unique indexes where business rules require uniqueness
- query safety: no unbounded find() without limit(); projection used to fetch only needed fields; $in arrays bounded in size; no $where or $eval usage; aggregation pipelines use $match early to reduce pipeline volume
- update patterns: atomic operators ($set, $inc, $push) preferred over full document replacement; $push with $each and $slice for bounded arrays; optimistic concurrency via version field (__v) when needed
- connection management: connection pooling configured; proper connection error handling and reconnection logic; connections closed on app shutdown; no connection per request pattern
- transaction usage: multi-document transactions only when atomicity across collections is required; proper session handling with startSession/commitTransaction/abortTransaction and error rollback
- migration safety: schema changes backward-compatible; no dropping fields that existing documents use without migration; proper handling of documents that predate schema changes (default values, sparse indexes)
- Mongoose-specific: lean() used for read-only queries; virtual fields not overused for computed data that should be stored; populate() depth bounded; discriminator key properly configured
```

### Security Agent (universal)
```
# security agent
Check all code changes for:
- SQL injection vulnerabilities
- XSS attack vectors
- CSRF protection gaps
- hardcoded secrets or credentials
- insecure dependency usage
- authentication/authorization flaws
- input validation gaps
```

### Performance Agent (universal)
```
# performance agent
Check code changes for:
- N+1 query patterns
- unnecessary re-renders (React/Vue)
- missing database indexes
- unbounded data fetching
- memory leak patterns
- blocking operations in async code
```
