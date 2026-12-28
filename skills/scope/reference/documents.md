# Scope Documents

## Step 4: Create Directory and Documents

Create under `draft` (later moves: Resume / `update` → `active`; `done` → `done`).

```bash
root=$(git worktree list --porcelain | awk 'NR==1{print $2}')
mkdir -p "$root/scopes/draft/[scope-name]/"
```

| Document | Content | Initiative | Feature | Task |
|----------|---------|-----------|---------|------|
| scope.md | Goal, non-goals, invariants, conventions, decisions, requirements, verification | Full | Standard | Lightweight |
| design.md | Alternatives, complexity, per quality model (`henia show 'scope.reference.quality-model'`) | Opt-in (complex) | Opt-in | Skip |
| tasks.yaml | Authoritative task status, dependencies, mutation paths | Feature breakdown + phases | Task breakdown | Single task |
| validation.yaml | Ambiguity scan, assumptions, reviewer config, review gate | Full | Full | Skip |
| resources/ | Implementation details (Step 3.6) | When provided | When provided | When provided |

scope.md frontmatter:

```yaml
---
created: [Date]
status: draft
issue_type: [Initiative|Feature|Task]
---
```

Conditional sections in scope.md:

| Section | Initiative | Feature | Task |
|---------|------------|---------|------|
| User Stories (P1/P2/P3) | Include | Skip | Skip |
| Given/When/Then Acceptance | Full | Standard | Simple |
| API Contract | If API work | Opt-in | Skip |
| Data Model | Include | Opt-in | Skip |

Non-Goals, Invariants, and Conventions are required for every issue type. scope.md states each fact once:

- Goal in at most 3 lines; one line per non-goal, decision, requirement, and criterion.
- Rationale beyond one clause lives in design.md; a decision links to its Alternatives entry there.
- Task dependencies live only in `tasks.yaml`; open questions only as `validation.yaml` assumptions.

## Step 5: Validate Structure and Execution Metadata

Run `henia lint <scope>/scope.md` and fix every error; the `tropos/scope` lint module defines the required structure.

A scope that creates or changes code opens `tasks.yaml` with these foundation tasks, per language it touches; every other task depends on them:

| Order | Task | Done when | Canonical source |
|---|---|---|---|
| 1 | Functional domain model (Wlaschin, *Domain Modeling Made Functional*): domain values, states, and workflow signatures as types; every body a stub, no behavior or I/O | The language's strictest checker passes; every domain rule maps to the type that encodes it or is named as a runtime check; no placeholder types remain | rules 1 to 3 of `henia show loqui --head` and their sections in the language's guide |
| 2 | Modern language guidelines applied to the touched code | Code follows the guide's idioms and edition | `loqui` guide for the language |
| 3 | Strict, pedantic lint setup | A checked-in config at the strictest level the guide defines, exceptions named per rule with a reason; one command runs format check, lint, and type check with warnings as errors and passes | the package's page under `loqui/gens/` and the Lints section of the language's guide |

A scope that creates a repository runs task 3 per `henia show 'scope#repository-bootstrap'` instead.

Task 1 iterates on the types alone until the domain fits: workflows as `input -> Result<output, error>` function types, unvalidated and validated inputs as distinct types, states as sum types. Behavior and tests start in the tasks that depend on it.

Before the scope is implementable, every task names explicit `depends_on` and `files` (expected mutation paths); these drive parallel dispatch. Set optional `domain` where the work belongs to one; it keys the approach providers its subagents receive (implement slots: `henia show 'implement#slots'`). Resolve missing paths with one bounded discovery wave, else record a scope gap; never force one serial pipeline per task. Executors derive batches from `depends_on` and `files` per parallel detection (`henia show 'implement.reference.parallel-detection'`). A harness todo list may mirror tasks for display; `tasks.yaml` stays authoritative, with no reverse sync.
