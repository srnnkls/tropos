# Implementation Review State

Write implementation findings, resolutions, deferred issues, batch review outcomes, and multi-batch integration review only to `scopes/<state>/<scope>/review.yaml`, their sole authority.

## Schema

```yaml
metadata:
  scope_name: auth-system
  branch: feat/auth-system
  last_updated: 2026-08-29T12:00:00Z
  total_batches: 3

gates:
  correctness: pass | fail | pending
  style: pass | fail | pending
  performance: pass | fail | pending
  security: pass | fail | pending
  architecture: pass | fail | pending
  abstractions: pass | fail | pending

batch_reviews:
  - batch: 1
    commit: a1b2c3d4
    tasks: [T001, T002]
    routing_epoch: 20260829T120000Z-a1b2c3
    reviewers:
      - id: general-claude-opus
        execution_class: native
        effort: high
        status: success | timeout | failed
    synthesized:
      gates: {correctness: pass, style: pass, performance: pass, security: pass, architecture: pass, abstractions: pass}
      critical_issues: 0
      high_issues: 0
      medium_issues: 1
    outcome: approved | changes_requested

issues:
  - id: H001
    batch: 1
    task: T001
    finding: "Exact admitted issue record from ../../review/reference/report.md"
    found_by: [general-claude-opus]
    status: open | resolved | deferred | residual | needs_decision
    resolution: null

integration_review:
  required: true  # false for one batch
  status: pending | in_progress | completed
  reviewers: []
  acceptance_criteria_met: false
  cross_batch_validation: pending | pass | fail
  issues: []
  recommendation: ready_to_merge | changes_requested | null
```

Each `finding` is the exact admitted issue object from the review report (`henia show 'review.reference.report'`); batch/task attribution and resolution state are implementation extensions. Derive deferred lists and readiness from issue statuses, task state, batch reviews, validation evidence, and the integration result; persist no rollups. Record the actual agent, effort, and execution class from the batch snapshot; do not copy live routing.

## Writes

After each Phase C wave, in one write with the batch commit:

1. append one batch entry;
2. update aggregate gates;
3. add only findings admitted by synthesis;
4. record resolutions, residuals, `needs_decision`, and medium deferrals.

A one-batch scope sets `integration_review.required: false`. A multi-batch scope writes one holistic integration result after all batches.

## Readers

- continue (`henia show 'continue'`): latest batch/integration outcome.
- implement (`henia show 'implement'`): blocking findings and readiness.
- scope (`henia show 'scope'`) `done`: required integration outcome.
