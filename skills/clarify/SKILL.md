---
name: clarify
description: Resolve ambiguities interactively with tracked changes. Use when resolving scope assumptions, ambiguous requirements, ambiguity-scan gaps or code review questions with an audit trail; not for initial scope validation or changing a scope fundamentally.
metadata:
  type: domain
henia:
  auto_invoke: false
  targets:
    claude:
      frontmatter:
        argument-hint: '[context]'
    codex:
      openai:
        interface:
          display_name: Clarify
          short_description: Apply the canonical clarify skill workflow
          default_prompt: Use $clarify for the requested task.
---

# Clarify Skill

Resolve ambiguities by editing the source documents and recording each change.

::::head

## Context Detection

| Context | Detection | Source |
|---------|-----------|--------|
| Scope | a scope's `validation.yaml` exists (scope location: `henia show 'scope#scope-location'`) | ambiguity_scan + assumptions |
| Code Review | a recent review report under `.tropos/peer/` | Review issues/questions |
| Standalone | Neither above | User-provided questions |

## Workflow

### Step 1: Load and Scan

- Scope: resolve the scope per scope location (`henia show 'scope#scope-location'`) and read its `validation.yaml`. Candidates are `ambiguity_scan` areas with `status: partial` or `status: missing` plus `assumptions` with `status: assumed`, deduplicated by area. None → report "No unresolved items" and exit.
- Code review: candidates are the issues marked as needing clarification in the most recent review report under `.tropos/peer/` (`peer path`: `henia show 'peer#report-layout'`).
- Standalone: ask the user what needs clarification, then run interactive Q&A.

### Step 2: Present Candidates

Per candidate, in the row order of the scope ambiguity scan (`henia show 'scope#step-3-validation-human-in-the-loop'`) table, ask the user:

:::user-question{header="${AREA}" question="${DESCRIPTION}"}
- [Generated options based on context]
- Defer: Skip for now
:::

### Step 3: Update Documents Directly

Integrate each resolved clarification into its section of `scope.md` (template: `henia show 'scope.templates.scope'`); never add a "## Clarifications" section.

| Clarification Area | Target Document | Target Section |
|--------------------|-----------------|----------------|
| Scope | scope.md | Goal or Non-Goals |
| Behavior | scope.md | Functional Requirements |
| Data Model | scope.md | Data Model |
| Constraints | scope.md | Constraints |
| Edge Cases | scope.md | Acceptance Criteria |
| Integration | scope.md | Technical Requirements |
| Terminology | scope.md | Context |
| Conventions | scope.md | Conventions or Invariants |

### Step 4: Record Clarification Session

Append a session to `clarification_sessions`; `doc_updates` lists every changed file and section:

```yaml
clarification_sessions:
  - id: S00${N}
    timestamp: ${ISO_TIMESTAMP}
    source: clarify  # or scope-review, code review if invoked from there
    questions:
      - id: Q001
        question: "${QUESTION}"
        answer: "${ANSWER}"
        area: ${TAXONOMY_AREA}
        doc_updates:
          - file: scope.md
            section: Requirements
            action: modified
```

### Step 5: Update Ambiguity Scan Status

Per resolved gap: set `ambiguity_scan.${area}.status` to `clear` and remove the gap from `ambiguity_scan.${area}.gaps`.

### Step 6: Update Assumptions

Per answered assumption: set `status: confirmed`, or `status: revised` with `assumed` replaced by the answer.

::::

:::related
- `scope` — creates scopes with ambiguity scans and assumptions, and clarifies during creation or review
- `implement` — refuses a scope whose review gate has not passed
- `code` — clarifies code review findings
:::
