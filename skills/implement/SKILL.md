---
name: implement
description: Strict delegated RED → GREEN → review workflow. Use only when explicitly invoked for a task, scope, verification, or debugging.
metadata:
  type: generic
henia:
  slots:
    implement.approach:
  variables:
    context_commands:
      - label: Active scopes
        command: find scopes -maxdepth 3 -name scope.md 2>/dev/null || true
      - label: Checkpoints
        command: find scopes -name checkpoint.yaml -maxdepth 3 2>/dev/null || true
      - label: Git status
        command: git status --short 2>/dev/null || true
      - label: Current branch
        command: git branch --show-current 2>/dev/null || true
      - label: Default reviewers
        command: peer defaults reviewers 2>/dev/null || true
      - label: Resolved routes
        command: peer route show -C . 2>/dev/null || true
  targets:
    claude:
      frontmatter:
        argument-hint: '[target]'
        allowed-tools: Bash(find *), Bash(ls *), Bash(git *), Bash(gh *), Bash(peer *), Bash(henia slots *)
    codex:
      openai:
        interface:
          display_name: Strict implementation
          short_description: Run delegated RED, GREEN, and review gates
          default_prompt: Use $implement to implement the requested task with delegated gates.
---

::::head{context slots="git.branching test.conventions test.approach implement.approach code.orientation code.style code.conformance code.validation review.criteria review.general review.architecture review.tests review.abstractions review.detectors"}


# Strict Implementation

:::instruction{priority=high}
Enter only on the user's explicit :$implement or a route the user selected; ordinary requests never enter. Never downgrade an explicit task to current-agent authoring.

The orchestrator coordinates and verifies. Fresh subagents write tests and production code. Every task runs RED → GREEN → review, with no pre-implementation test-review phase.
:::

:::routes
Pre-parse `--config`, `--worktree`, `--base`, `--state`, and GitHub issue references per `henia show 'implement.reference.configuration'` and `henia show 'implement.operations.execute'`.

| Target | Action |
|---|---|
| `config ...` | Update the selected scope's implementation routing |
| `verify` or `done` | Follow `henia show 'implement.operations.verify'` |
| `debug` or `trace` | Follow `henia show 'implement.operations.debug'` |
| Scope path or unique active scope | Follow `henia show 'implement.operations.execute'` |
| GitHub issue (`#N` or URL) without a scope | Run the single-task pipeline with the issue body as requirements |
| File path or task description | Run the single-task pipeline below |
| Missing or ambiguous | Ask for the target |
:::

## Branch Gate

Never dispatch mutating agents on `main`, `master`, or an unrelated branch.

- Scope or GitHub issue: the branch the `git.branching` providers (git slots: `henia show 'git#slots'`) name.
- Direct task: the current non-trunk branch; on trunk, ask for or create a task branch.
- A new branch gets a worktree (`henia show 'git#checkouts'`).
- Base drift: `henia show 'implement.reference.base-drift-preflight'`.

## Slots

| Slot | Covers |
|---|---|
| `implement.approach` | How implementers and fixers shape a change. Keyed by task domain as `implement.approach.<domain>`; providers of the slot itself reach every domain, and all providers apply together. |

Every task carries a `domain`: the scope task's field, or for a direct task one the orchestrator names from its files and requirements before dispatch. It keys `implement.approach` and the test skill's (`henia show 'test#slots'`) `test.approach` for that task's subagents.

::::

## Single-Task Pipeline

Run `henia show 'implement.operations.execute'` phases A–C and synthesis (sections 4–7) for the one task, without a persisted checkpoint or batch commit. Snapshot routing once in memory per `henia show 'implement.reference.configuration'`; the peer routing contract (`henia show 'peer.reference.routing'`) owns host compatibility, variants, fan-out, effort, and report paths. Verify GREEN with the `code.validation` rows from code slots (`henia show 'code#slots'`), run as is, and refactor only the changed mechanism. Cleared review plus final native validation completes the run; no integration review.

## Scope Pipeline

Follow `henia show 'implement.operations.execute'`. Within a phase, dispatch serially only when one result changes another prompt.

## Failure and Recovery

Follow `henia show 'implement.operations.execute#recovery-rules'`; a user-issued :$continue authorizes redispatch of the exact recorded wave. Reviewer failures: result-eligibility gate (`henia show 'review.reference.harnesses#results'`).

## Stop Condition

Stop when requirements are implemented, focused and directly affected native validation passes, review clears, and no known blocker remains. No adjacent cleanup, extra review wave, or extra confidence run.

:::references
- `henia show 'implement.operations.execute'` — scope execution
- `henia show 'implement.operations.verify'` — completion evidence
- `henia show 'implement.operations.debug'` — bounded root-cause work
- `henia show 'implement.reference.configuration'` — canonical role routing
- `henia show 'implement.reference.subagent-workflow'` — dispatch prompts
- `henia show 'implement.reference.report'` — implementer and fix reports
- `henia show 'test.reference.report'` — tester report
- `henia show 'review.reference.report'` — reviewer report
- `henia show 'implement.reference.checkpoint-format'` — recovery state
- `henia show 'implement.reference.parallel-detection'` — task batching
- the `tester`, `implementer` and `reviewer` agent definitions — canonical role contracts
:::
