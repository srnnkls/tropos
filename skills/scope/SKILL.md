---
name: scope
description: Unified scope lifecycle. Auto-detects operation from argument or presents selection menu. Routes to create, review, update, done, or list. Creation clears a mandatory multi-agent review gate before the scope is implementable.
metadata:
  type: domain
henia:
  slots:
    scope.templates:
    scope.bootstrap: keyed(unique(path))
  provides:
    scope.templates: {section: templates}
  targets:
    claude:
      frontmatter:
        argument-hint: '[operation|name] [scope-name]'
        allowed-tools: Bash(find *), Bash(git branch *), Bash(git log *), Bash(git status *), Bash(git diff *), Bash(git worktree list *), Bash(peer *)
    codex:
      openai:
        interface:
          display_name: Scope
          short_description: Apply the canonical scope skill workflow
          default_prompt: Use $scope for the requested task.
  variables:
    context_commands:
      - label: Active scopes
        command: find "$(git worktree list --porcelain | awk 'NR==1{print $2}')/scopes" -maxdepth 3 -name scope.md 2>/dev/null || true
      - label: Current branch
        command: git branch --show-current 2>/dev/null || true
      - label: Available peers
        command: peer list 2>/dev/null || true
      - label: Default reviewers
        command: peer defaults reviewers 2>/dev/null || true
---

::::head{context slots="scope.templates"}


# Scope Dispatcher

## Slots

| Slot | Covers |
|---|---|
| `scope.templates` | Scope document templates; replaces the files under [Templates](#templates) it covers |
| `scope.bootstrap` | Per-language bootstrap for a new repository (`scope.bootstrap.<language>`); replaces the hand-written lint setup of foundation task 3 (`henia show 'scope.reference.documents#step-5-validate-structure-and-execution-metadata'`) for that language |

## Scope Location

Scopes live only in the main worktree at `<repo-root>/scopes/<state>/<name>/`, `<state>` ∈ {draft, active, done}, each name in one state. Linked worktrees never hold a copy of `scopes/` or the skill files. Resolve the root before touching any scope file:

```bash
root=$(git worktree list --porcelain | awk 'NR==1{print $2}')
```

To reach `./scopes/` from a worktree, add `scopes/  symlink` to `.worktreeinclude` at the repo root and run `git worktreeinclude apply` in the worktree (worktree: `henia show 'git.reference.worktree'`). Never copy.

Locate `<name>` by searching `scopes/{draft,active,done}/<name>/`; without a name, take the most recent `scopes/*/*/scope.md`.

Promote `draft` → `active` by setting `status: active` in `scope.md` frontmatter and running `git mv scopes/draft/<name> scopes/active/<name>` (`mv` if untracked), always together.

:::routes{ordered protocol}
| Pattern | Route | Action |
|---|---|---|
| `review [name]` | Review | Multi-agent review; record the result in `validation.yaml.review_gate`: `henia show 'scope.reference.review'` |
| `issue [name]` | Issue | Publish the scope as a GitHub issue tree via the `issue` skill: `henia show 'scope.reference.issue'` |
| `update [name]` | Update | Sync tasks.yaml status from git history: `henia show 'scope.reference.update'` |
| `done [name]` | Complete | Set status to `done`: `henia show 'scope.reference.operations#done'` |
| `list` | List | Show all scopes with status: `henia show 'scope.reference.operations#list'` |
| `<name>` matching existing scope (search `scopes/{draft,active,done}/<name>`) | Resume | Show scope, offer operations; promote `draft`→`active` if work has started |
| `<name>` not matching existing | Create | Create new scope under `scopes/draft/<name>/`: `henia show 'scope.reference.create'` |
| No argument, branch-associated scope exists | Resume | Show it; promote `draft`→`active` if work has started |
| No argument, no scope | Create | Ask what to scope, then `henia show 'scope.reference.create'` |
:::

## Menu Fallback

With no argument or an unrecognized keyword, ask the user and run the selected route:

:::user-question{header="Scope" question="What would you like to do?"}
- Create: Define a new scope with requirements and tasks
- Review: Multi-agent scope review with parallel reviewers
- Issue: Publish the scope as a GitHub issue tree
- Update: Sync task status from git history
- List: Show all scopes with status
:::

# Resume Workflow

1. Locate the scope; read `scope.md` frontmatter and `tasks.yaml`.
2. Promote it if any task is `in_progress` or `done`, git log shows commits referencing the scope since creation, or the user selects "implement" or "continue".
3. Show a scope summary and offer operations.

::::

## Repository Bootstrap

A scope that creates a repository runs foundation task 3 through the language's bootstrap provider, which deploys the managed lint configuration and gate:

:slot[scope.bootstrap]

A language without a provider, and every existing repository, keeps the hand-written setup.

## Templates

- `henia show 'scope.templates.scope'`
- `henia show 'scope.templates.design'`
- [tasks.yaml](templates/tasks.yaml)
- [validation.yaml](templates/validation.yaml)

:::related
- `clarify` — resolve ambiguities in scope context
- `implement` — execute tasks from a scope
- `continue` — resume from a checkpoint
- `review` — routes scope targets to :$scope with `review`
:::
