# Implementation Reports

Handoffs for implement (`henia show 'implement'`). Return only the requested YAML; limit command output to the last 20 relevant lines.

## Implementer

```yaml
implementer_report:
  status: success | blocked
  implementation_files: [src/feature.py]
  ownership:
    - definition: src/feature.py:parse_window
      candidates: [src/util/time.py:parse_span, "dateutil.parser.parse"]
      decision: reuse | extend | new
      owner: src/feature.py:parse_window
  providers_applied:
    - slot: code.style.python
      applied: "rule or section applied to this change"
  test_command: "focused command"
  test_output: |
    [last 20 relevant lines]
  blocked_reason: null
```

`ownership` lists each definition the change adds that owns behavior, with candidates from structural queries and from installed dependencies' APIs as `path:symbol` or package API; `[]` when none. `providers_applied` names, per slot provider read for the task, the rules the change applied; `[]` when the skills list none for it. `success` requires verified GREEN evidence. `blocked` names the conflicting requirement, invalid RED evidence, unavailable dependency, or public-surface decision.

## Fix

```yaml
fix_report:
  status: success | blocked
  fixes_applied:
    - issue: "admitted finding"
      fix: "shared mechanism changed"
  providers_applied:
    - slot: code.style.python
      applied: "rule or section applied to this change"
  test_output: |
    [last 20 relevant lines]
  blocked_reason: null
```

`providers_applied` follows the implementer rule. Fix reports never include residual, deferred, or `needs decision:` work.
