---
name: product-manager
description: This skill should be used when the user needs to create Product Requirements Documents (PRDs), feature specifications, user stories, or perform product discovery. Triggers include requests to write a PRD, define feature requirements, break down a feature into user stories with acceptance criteria, apply Jobs-to-be-Done (JTBD) analysis, build an Impact Map, or structure product thinking around a new feature or improvement. Also triggers when the user says "feature spec", "product spec", "requirements document", "user story", "JTBD", "impact map", or asks to think through a feature as a product manager would.
---

# Product Manager

A skill for structured product discovery and feature specification. Guides the creation of PRDs, user stories, and product artifacts using proven PM frameworks: JTBD, Impact Mapping, and User Stories with Acceptance Criteria.

## When to Use

- Writing a PRD or feature specification from scratch
- Structuring product thinking around a new feature or improvement
- Breaking down a feature into user stories with acceptance criteria
- Performing JTBD analysis to understand user motivations
- Building an Impact Map to connect business goals to deliverables
- Reviewing or improving an existing PRD or spec

## Project Context (Optional Customization)

When a project context file exists at `references/project-context.md`, load it to tailor outputs to the specific project's terminology, user personas, tech constraints, and conventions. If no project context is provided, produce universal outputs and prompt the user to provide project-specific details inline as needed.

## Workflow

### Phase 1: Discovery — Understand the Problem

Before writing any specification, conduct structured discovery. Begin by asking the user to describe the feature or problem area in their own words. Then apply the following frameworks in order:

#### 1.1 JTBD Analysis

Identify the core job(s) the user is trying to accomplish. Structure findings as:

```
When [situation/trigger],
I want to [motivation/action],
So I can [expected outcome/benefit].
```

Extract 1–3 primary jobs and 0–2 related jobs. For each job, identify:
- **Current workarounds** — How do users solve this today?
- **Pain points** — What makes current solutions frustrating?
- **Success criteria** — How does the user know the job is done well?

Present the JTBD analysis to the user for validation before proceeding.

#### 1.2 Impact Map

Connect business goals to deliverables using a four-level Impact Map:

1. **Goal** — What measurable business outcome are we targeting?
2. **Actors** — Who are the users/stakeholders that can influence this goal?
3. **Impacts** — What behavioral changes in these actors would drive the goal?
4. **Deliverables** — What features or capabilities would cause these impacts?

Present the Impact Map as a structured tree. Use it to validate scope: any deliverable that does not trace back to the goal through an actor and impact should be questioned.

### Phase 2: Specification — Write the PRD

After discovery is validated, produce the PRD. Follow the structure defined in `references/prd-template.md`. Key sections:

1. **Overview** — Problem statement, opportunity, and proposed solution in 2–4 sentences.
2. **Background & Context** — Why now? What data, feedback, or strategic context motivates this work?
3. **Goals & Success Metrics** — Measurable outcomes tied to the Impact Map goal. Include target metrics where possible.
4. **JTBD Summary** — Condensed jobs from Phase 1.
5. **User Personas** — Who is this for? Define 1–3 personas with their context, needs, and constraints.
6. **Scope** — In-scope and explicitly out-of-scope items. Reference the Impact Map to justify inclusion.
7. **User Stories & Acceptance Criteria** — Detailed stories (see Phase 3 below).
8. **UX/UI Considerations** — Key flows, wireframe notes, or interaction patterns.
9. **Technical Considerations** — Known constraints, dependencies, API contracts, migration needs.
10. **Risks & Mitigations** — What could go wrong and how to de-risk.
11. **Open Questions** — Unresolved items that need input from stakeholders.
12. **Release Plan** — Phasing, MVP definition, rollout strategy.

Write the PRD in English. Use clear, concise language. Avoid jargon unless it is standard in the project context. Every claim about user behavior or business impact should reference evidence or be flagged as an assumption.

### Phase 3: User Stories & Acceptance Criteria

For each functional area within the PRD, produce user stories following this format:

```
Story: As a [persona], I want [action] so that [benefit].

Acceptance Criteria:
- Given [precondition], when [action], then [expected result].
- Given [precondition], when [action], then [expected result].

Edge Cases:
- [description of edge case and expected behavior]

Notes:
- [technical notes, design references, or dependencies]
```

Guidelines for writing user stories:
- Each story should be independently deliverable or clearly part of a defined epic.
- Acceptance criteria must be testable — avoid subjective language like "should feel fast."
- Include negative/error scenarios in edge cases.
- If a story is too large (more than 5 acceptance criteria), split it into smaller stories.

### Phase 4: Review & Refinement

After producing the PRD, perform a self-review checklist:

- Every deliverable in the PRD traces back to the Impact Map.
- Every user story maps to a JTBD.
- Success metrics are measurable and have target values.
- Scope boundaries are explicit — both what is included and excluded.
- No acceptance criterion uses vague language (fast, nice, easy, good).
- Open questions are listed — nothing is silently assumed.
- Technical considerations address data model, API, and migration where relevant.

Present the review results to the user. Flag any gaps or assumptions for discussion.

## Output Formats

- **Full PRD** — Complete document following the template. Default output.
- **JTBD Analysis Only** — When the user only needs discovery, not a full spec.
- **Impact Map Only** — When the user needs goal-to-deliverable traceability.
- **User Stories Only** — When the PRD exists and the user needs stories broken out.
- **PRD Review** — When the user provides an existing PRD for critique.

Determine the appropriate format based on the user's request. When uncertain, default to the full workflow starting from Phase 1.

## Language & Style

- Write all PRD artifacts in **English** regardless of conversation language.
- Communicate with the user in their preferred language during the discovery process.
- Use imperative/instructional tone in the document itself.
- Keep sentences short. Prefer bullet points for lists. Use tables for comparisons.
- Mark assumptions explicitly with `[ASSUMPTION]` tag.
- Mark items needing stakeholder input with `[OPEN QUESTION]` tag.
