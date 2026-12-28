# Scope Review

Runs as the creation gate (Step 8: `henia show 'scope.reference.create#step-8-review-gate-mandatory'`) or standalone via scope (`henia show 'scope'`) with `review <name>`, with the same gate semantics.

### Step 1: Identify Scope

Locate the scope per Scope Location (`henia show 'scope#scope-location'`); read `scope.md`, `tasks.yaml`, `validation.yaml`, and `design.md` if present. If not found, list available scopes, suggest the closest match, and ask.

### Step 2: Select Reviewers

Select reviewers and one shared effort per reviewer selection (`henia show 'review#reviewer-selection'`). With no reviewers selected, return to reviewer configuration (Step 3.7: `henia show 'scope.reference.create#step-37-configure-scope-reviewers'`).

Host-native reviewers check codebase features, terminology, patterns, documentation standards, dependency/API existence, and design depth. External reviewers (via `peer`) check newcomer gaps, term consistency, task coherence, clarity, and self-contained reasoning; they cannot see the codebase and may flag project conventions.

Dispatch details: review (`henia show 'review'`), harnesses (`henia show 'review.reference.harnesses'`), models (`henia show 'review.reference.models'`).

### Step 3: Dispatch Reviewers in Parallel

Review prompt template:

```
You are reviewing a scope for completeness and feasibility.

## Scope Documents
[Include scope.md content]
[Include tasks.yaml content]
[Include design.md content if present]
[Include validation.yaml assumptions]

## Review Focus
Evaluate against these gates:
1. **Completeness** - Are all requirements specified? Missing behaviors? (Structure is `henia lint`'s; run it before dispatch.)
2. **Consistency** - Do documents contradict each other? Ambiguous terms?
3. **Feasibility** - Can tasks be implemented as described? Missing dependencies?
4. **Clarity** - Would a fresh developer understand what to build?
5. **Design Depth** - Are alternatives substantiated, complexity justified? (n/a if no design.md)
6. **Assumptions** - What does the scope take for granted without recording it? Which statements would two developers implement differently? Are recorded load-bearing assumptions sound?

## Output Format
Return the exact YAML reviewer_report schema embedded below.
```

Append the exact [Reviewer Report](#reviewer-report) schema. Mint the report directory with `outdir=$(peer path scope-{name} review)` and save the prompt as `{outdir}/prompt.md`.

In one assistant message, dispatch every selected reviewer using peer routing (`henia show 'peer.reference.routing'`), then apply the canonical review result gate (`henia show 'review.reference.harnesses#results'`). On timeout or error, keep completed reports, apply that gate, and redispatch only the missing reports for the same wave.

### Step 4: Synthesize Reviews

1. Extract YAML from every output, falling back to partial YAML, else mark the reviewer failed. For malformed YAML, report the reviewer with a raw snippet and continue.
2. Merge, aggregate gates and severity, and prioritize per review synthesis (`henia show 'review.reference.synthesis'`); record actual reviewer aliases in `found_by`.
3. Rank questions by the ambiguity scan (`henia show 'scope.reference.create#step-3-validation-human-in-the-loop'`).

### Step 5: Present Review

1. Show the gate summary and issues per the synthesis presentation formats (`henia show 'review.reference.synthesis#issue-presentation-format'`).
2. Ask the user clarifying questions, grouped by taxonomy area.
3. Add the clarification session with its answers to `validation.yaml`; record deferred items as `assumptions`.
4. Add each unrecorded assumption the reviewers surfaced to `assumptions` with `source: scope-review`; ask the user to confirm or revise every `load_bearing` one still `assumed`.

### Step 6: Record Gate Result and Recommend Action

Triage per review synthesis (`henia show 'review.reference.synthesis'`): a `critical`/`high` issue blocks only when it names a concrete scope defect — a requirement contradicting another, a task with no achievable acceptance criterion, an unsatisfiable dependency. Reviewer agreement is not validity. Record findings that only narrow, restate, or re-litigate a grounded question as deferred nits; they do not fail the gate.

Write `review_gate` in `validation.yaml`:

- No triaged `critical`/`high` and no `load_bearing` assumption with `status: assumed` → `status: passed` with reviewers, timestamp, `blocking_resolved`, and deferred `medium` nits. Report "Ready for implementation."
- Otherwise → `status: failed`. Fold the findings into `scope.md` / `tasks.yaml` / `design.md` and re-run within the synthesis round limits (`henia show 'review.reference.synthesis'`).

## Report Schema

Use this document schema, not the runtime code-failure schema: `description` names a concrete contradiction, omission, or infeasible requirement; `clarifying_questions` records missing decisions.

### Reviewer Report

```yaml
reviewer_report:
  reviewer: {reviewer-id}  # from `peer list`
  gates:
    completeness:
      status: pass | fail
      issues: []
    consistency:
      status: pass | fail
      issues: []
    feasibility:
      status: pass | fail
      issues: []
    clarity:
      status: pass | fail
      issues: []
    design_depth:
      status: pass | fail | n/a
      issues: []
    assumptions:
      status: pass | fail
      issues: []
  issues:
    - severity: critical | high | medium
      gate: completeness | consistency | feasibility | clarity | design_depth | assumptions
      area: scope | behavior | data_model | constraints | edge_cases | integration | terminology | conventions | design
      description: "Clear description"
      suggestion: "Actionable fix"
  clarifying_questions:
    - area: scope | behavior | ...
      question: "What needs clarification?"
  strengths:
    - "Positive observation"
```

### Synthesized Report

```yaml
synthesized_report:
  reviewers: [{reviewer-id}, …]
  gates:
    completeness:
      status: pass | fail
      failed_by: []
  issues:
    - id: C1
      severity: critical
      gate: completeness
      area: edge_cases
      description: "Missing error handling"
      suggestion: "Add error case"
      found_by: [{reviewer-id}, …]
  recommendation: ready_to_implement | address_issues
```

## Severity

| Severity | Definition | Action |
|----------|------------|--------|
| `critical` | Blocks implementation | Must fix before proceeding |
| `high` | Significant gap | Must fix before proceeding |
| `medium` | Minor improvement | Can proceed, address later |

Taxonomy areas: ambiguity scan (`henia show 'scope.reference.create#step-3-validation-human-in-the-loop'`); `design` covers alternatives and complexity analysis.
