# Scope Operations

## Done

For scope (`henia show 'scope'`) with `done <name>`:

1. Locate the scope per Scope Location (`henia show 'scope#scope-location'`) and read its `tasks.yaml`. If any task is not done, warn and ask whether to proceed or update first.
2. Set its frontmatter `status: done` and, unless already in `done/`, run `git mv scopes/<state>/<name> scopes/done/<name>` (`mv` if untracked).
3. Present a completion summary.
4. Offer: "Delete scope directory? Git history preserves everything."

## List

For scope (`henia show 'scope'`) with `list`: read `status`, `created`, `issue_type` from every `scopes/*/*/scope.md` in the main worktree and present a table grouped by state:

```
| Scope | Status | Type | Created |
|-------|--------|------|---------|
```

Flag any scope whose frontmatter `status` differs from its parent directory.
