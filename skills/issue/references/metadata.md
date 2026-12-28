# Issue metadata (type, parent, dependencies)

Set type, parent, and depends-on / blocks (`A depends on B` = `B blocks A`) only on GitHub's native fields via `issue` flags or subcommands, never as body lines or sections. Never hardcode type or node IDs.

## Choosing the type

- Feature — user-facing capability or slice of behavior with value on its own.
- Task — implementation unit under a parent Feature (or Initiative).
- Bug / Initiative — only on explicit request.

Unstated type: ask the user with header `"Issue type"`, options `Feature` and `Task`; never infer it from the body.

## Choosing the parent

Features sit under an Initiative or at top level; Tasks under a Feature. The parent is a sub-issue relationship (`addSubIssue` GraphQL mutation).

Unstated parent (never set one the user has not confirmed):

- Task: ask the user, pre-seeded from `gh issue list --state open --search "type:Feature" --json number,title --limit 20`; offer `No parent` only when context suggests a standalone Task.
- Feature: ask for a parent Initiative; default `No parent` when the repo has no open Initiative.

## Choosing depends-on / blocks

Depends on: this issue cannot start/merge until the referenced one lands. Blocks: the reverse. Set each edge once, in the user's direction.

- User said "depends on #N" / "blocks #N": set it without asking.
- Sketch references prior or future work: ask the user with questions `"Depends on"` and `"Blocks"`, option `None`, free text allowed. Never derive edges from the body alone.
- Trivial standalone issues: do not ask.

## Raw mutations

For operations `issue` lacks:

| Mutation | Arguments |
|---|---|
| `updateIssueIssueType` | `issueId`, `issueTypeId` (`null` clears the type) |
| `addSubIssue` / `removeSubIssue` | `issueId` = parent, `subIssueId` = child; `replaceParent: true` moves a child |
| `addBlockedBy` / `removeBlockedBy` | `issueId` = blocked side, `blockingIssueId` = blocker; `A blocks B` → `issueId` = B; remove when an updated issue's dependencies changed |
