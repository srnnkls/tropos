---
name: code
description: Code domain context for explicit implementation, review, and test workflows.
metadata:
  type: domain
henia:
  slots:
    code.style: keyed(list(path))
    code.conformance:
    code.validation: keyed(list(command))
    code.orientation:
  provides:
    code.conformance: {section: conformance}
  variables:
    context_commands:
      - label: Git status
        command: git status --short 2>/dev/null || true
      - label: Languages detected
        command: find . -maxdepth 3 -name "*.py" -o -name "*.go" -o -name "*.rs" -o -name "*.ts" -o -name "*.js" 2>/dev/null
  targets:
    claude:
      frontmatter:
        argument-hint: '[operation] [target]'
    codex:
      openai:
        interface:
          display_name: Code workflows
          short_description: Route implementation, review, and test workflows
          default_prompt: Use $code to select an explicit code workflow.
---

:::::head{context slots="code.orientation code.style code.conformance code.validation test.conventions test.approach implement.approach review.criteria review.general review.architecture review.tests review.abstractions review.detectors"}


# Code Domain

Run an operation below only on explicit skill invocation; an ordinary task implies none.

:slot[code.orientation]{.inline}

::::instruction{priority=high}
:::routes
| Argument | Action |
|---|---|
| `implement <target>` | Invoke :$implement with `<target>` and code context |
| `review <target>` | Invoke :$review with `<target>` and code review roles |
| `test <target>` | Invoke :$test with `<target>` and local test conventions |
| Missing | Ask which explicit operation to run |
:::

::::

:::::

## Slots

| Slot | Covers |
|---|---|
| `code.style` | Style guidance for Implementation Context and the Compliance role, per language as `code.style.<language>` |
| `code.conformance` | Style and architecture validation before writing source, per language as `code.conformance.<language>`; replaces [Conformance](#conformance) |
| `code.orientation` | Repository orientation and structural queries: overview, callers, callees, references, definition-level diff, symbol history |
| `code.validation` | Native lint, typecheck, and build commands for directly affected native validation, one per language as `code.validation.<language>`, run as is |

## Implementation Context

- Orient per the Global Agent Contract's Tools and context section. Query callers, callees, or references only for a changed symbol whose immediate relationship is unresolved.
- Before writing source, apply the `code.conformance` providers. Read each `code.style` provider once and only the topic files the change needs.
- Execute directly unless explicit :$implement activated the strict delegated pipeline.

## Conformance

Before writing source in a language:

1. Apply its `code.style.<language>` providers and, inside a scope, the scope's Conventions and Invariants.
2. Without a `code.style.<language>` provider, apply the loqui guide of the most similar language (listed by `henia show loqui --head`), translated into the target language's idioms, and name the guide used. The four rules in that head hold for every language.
3. Mirror the nearest existing code for what the guides leave open.
4. When guides, existing code, and the task conflict or leave a style or architecture choice open, decide by the four rules, take the choice that is easiest to change later, and name it in the report. Ask the user, or return `gap` or `blocked` as a delegated tester or implementer, only where the choice changes what the task delivers.

## Test Context

Conventions: a `test.conventions` provider (test slots: `henia show 'test#slots'`), else nearby tests; load a language test guide only when neither settles the pattern. The test skill (`henia show 'test'`) owns count, time, attempt, tooling, and exploration ceilings.

## Review Roles

| Role | Gates | Canonical focus |
|---|---|---|
| General | Correctness, Security, Performance | `henia show 'code.reference.roles.general'` |
| Architecture | Architecture | `henia show 'code.reference.roles.architecture'` |
| Compliance | Style | `henia show 'code.reference.roles.compliance'` |
| Abstractions | Abstractions | `henia show 'code.reference.roles.abstractions'` |

Write each role prompt per review dispatch prompt (`henia show 'review.reference.harnesses#dispatch-prompt'`) and dispatch per concurrent dispatch (`henia show 'review.reference.harnesses#concurrent-dispatch'`); role files supply behavior. Every role applies the finding bar (`henia show 'review.reference.finding-bar'`) and returns only the requested reviewer schema. Review synthesis (`henia show 'review.reference.synthesis'`) owns disposition, grouping, user decisions, targeted re-review, and stopping.

:::references
- `henia show 'code.reference.playbook'` — bounded edge-case handling
- `henia show 'code.reference.checklist'` — gate checklist
- review report (`henia show 'review.reference.report'`) — YAML schemas
- review finding bar (`henia show 'review.reference.finding-bar'`) — admission and sufficiency
- review synthesis (`henia show 'review.reference.synthesis'`) — disposition and round limits
:::
