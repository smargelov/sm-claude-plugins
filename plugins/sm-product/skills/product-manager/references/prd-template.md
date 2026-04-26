# PRD Template

Use this template as the structural backbone for every PRD produced by the product-manager skill.

---

## [Feature Name]

**Author:** [name]
**Date:** [date]
**Status:** Draft | In Review | Approved
**Version:** 1.0

---

### 1. Overview

[2–4 sentence summary: what problem this solves, for whom, and the proposed approach.]

### 2. Background & Context

[Why this feature matters now. Reference data, user feedback, competitive landscape, or strategic priorities that motivate this work.]

### 3. Goals & Success Metrics

| Goal | Metric | Current Baseline | Target | Measurement Method |
|------|--------|-----------------|--------|-------------------|
| [Goal from Impact Map] | [Specific metric] | [Current value or "TBD"] | [Target value] | [How to measure] |

### 4. Jobs to Be Done

| # | Job Statement | Current Workaround | Key Pain Point |
|---|--------------|-------------------|----------------|
| 1 | When [situation], I want to [action], so I can [outcome]. | [How users handle this today] | [Primary frustration] |

### 5. User Personas

#### Persona: [Name / Role]
- **Context:** [Who they are, what they do]
- **Needs:** [What they need from this feature]
- **Constraints:** [Technical literacy, time pressure, access limitations]

### 6. Impact Map

```
Goal: [Measurable business outcome]
├── Actor: [User type 1]
│   ├── Impact: [Behavioral change]
│   │   ├── Deliverable: [Feature/capability]
│   │   └── Deliverable: [Feature/capability]
│   └── Impact: [Behavioral change]
│       └── Deliverable: [Feature/capability]
└── Actor: [User type 2]
    └── Impact: [Behavioral change]
        └── Deliverable: [Feature/capability]
```

### 7. Scope

**In Scope:**
- [Feature / capability — reference Impact Map deliverable]

**Out of Scope:**
- [Explicitly excluded item — brief reason]

### 8. User Stories & Acceptance Criteria

#### Epic: [Epic Name]

**Story PM-001:** As a [persona], I want [action] so that [benefit].

Acceptance Criteria:
- Given [precondition], when [action], then [expected result].
- Given [precondition], when [action], then [expected result].

Edge Cases:
- [Edge case description and expected behavior]

Notes:
- [Dependencies, design references, technical notes]

---

**Story PM-002:** As a [persona], I want [action] so that [benefit].

[...repeat format...]

### 9. UX/UI Considerations

- **Key User Flows:** [Describe primary paths through the feature]
- **Wireframe Notes:** [Layout, interaction patterns, responsive behavior]
- **Accessibility:** [Keyboard navigation, screen reader support, contrast]
- **Error States:** [How errors are communicated to the user]

### 10. Technical Considerations

- **Architecture:** [High-level approach, affected services/components]
- **Data Model:** [New entities, schema changes, migrations]
- **API:** [New or modified endpoints, contracts]
- **Dependencies:** [External services, libraries, team dependencies]
- **Performance:** [Expected load, latency requirements, caching strategy]

### 11. Risks & Mitigations

| Risk | Likelihood | Impact | Mitigation |
|------|-----------|--------|-----------|
| [What could go wrong] | Low/Medium/High | Low/Medium/High | [How to prevent or reduce impact] |

### 12. Open Questions

| # | Question | Owner | Due Date | Resolution |
|---|---------|-------|----------|-----------|
| 1 | [Unresolved question] | [Who decides] | [When needed] | [Pending] |

### 13. Release Plan

- **MVP (Phase 1):** [Minimal set of stories that deliver core value]
- **Phase 2:** [Enhancements after initial launch]
- **Rollout Strategy:** [Feature flag, % rollout, beta group, full release]
- **Rollback Plan:** [How to revert if issues arise]

---

### Appendix

[Optional: diagrams, data analysis, competitive research, user interview excerpts]
