---
name: issue
description: GitHub issue operations — author or update issues against a canonical template, and create PRs from a branch/issue. Authoring drafts to a git-ignored `.tropos/issue/` folder, clears the default reviewer gate resolved through canonical routing, then publishes with issue type and parent/depends-on/blocks edges. Use for "create an issue", "open an issue", "update issue
metadata:
  type: domain
henia:
  slots:
    issue.template:
  provides:
    issue.template: {section: template}
  targets:
    claude:
      frontmatter:
        argument-hint: '[number|pr] [args]'
        allowed-tools: Bash(gh issue *), Bash(gh pr *), Bash(gh api *), Bash(gh repo view *), Bash(git branch *), Bash(git push *), Bash(git rev-parse *), Bash(git log *), Bash(git merge-base *), Bash(issue *), Bash(peer *)
    codex:
      openai:
        interface:
          display_name: Issue
          short_description: Apply the canonical issue skill workflow
          default_prompt: Use $issue for the requested task.
  variables:
    context_commands:
      - label: Current branch
        command: git branch --show-current 2>/dev/null || true
      - label: Default reviewers
        command: peer defaults reviewers 2>/dev/null || true
      - label: Next issue number (predicted; for the `.tropos/issue/` draft filename on **create**)
        command: gh api 'repos/{owner}/{repo}/issues?state=all&per_page=1' --jq '(.[0].number // 0) + 1' 2>/dev/null || echo "?"
---

::::head{context slots="issue.template"}


Publish reconciles the predicted number to the real one. On update, use the edited issue's number.

# Issue Skill

## Slots

| Slot | Covers |
|---|---|
| `issue.template` | Title format, section structure, and type and parent conventions; replaces the [Template](#template) defaults |

:::routes{ordered protocol}
| Pattern | Route | Action |
|---|---|---|
| `pr` (with or without args) | Create PR | Read and follow `henia show 'issue.operations.pr'` |
| Issue number (`172`, `#172`, "update #172") | Update issue | Fetch with `gh issue view <n>`; [Workflow](#workflow), publish with `issue edit <n>` |
| Anything else (free-text subject, or empty) | Create issue | [Workflow](#workflow), publish with `issue create` |
:::

Resolve the repo with `gh repo view --json nameWithOwner -q .nameWithOwner`, not from the remote URL.

## `issue` helper (the `issue` command)

`issue <subcommand>` (source and GraphQL in `skills/issue/scripts/issue`; `issue help` lists subcommands) resolves the repo and node/type IDs at runtime.

| Endpoint | Does |
|---|---|
| `issue next` | predicted next number |
| `issue draft <n> <type> "<title>"` | create `.tropos/issue/`, print the draft path |
| `issue review <n>\|<draft> [--reviewers aliases] [--effort level]` | peer half of the [Review gate](#review-gate-before-publish); mints the report directory via `peer path`, embeds the prompt, fans out |
| `issue create --type T --title … --body-file F [--parent N] [--depends-on L] [--blocks L]` | publish (workflow step 6); prints `<number>\t<url>` |
| `issue verify <n>` | read back type, parent, blockedBy, blocking |
| `issue parent <parent#> <child#>`, `issue depends-on <n> <dep#,…>`, `issue blocks <n> <target#,…>` | set one edge (`addSubIssue` / `addBlockedBy`) |
| `issue set-type <n> "<Type>"`, `issue type-id "<Type>"`, `issue node <n>` | set type; look up type / node IDs |
| `issue purge [<n>]` | `trash` drafts in `.tropos/issue/` and reports in `.tropos/peer/issue-*` (all, or one issue's) |

Requires `issue`, `peer`, authenticated `gh`; the review gate also needs `peer route sync` routes and authenticated peer harnesses.

## Template

- Sections: `henia show 'issue.references.template'`.
- Title: `<Module> — <short summary>`, em-dash (—).
- Type and parent: `henia show 'issue.references.metadata'`.

## Workflow

1. Read the `issue.template` providers. Orient and match the repo (`henia show 'issue.references.sketches#the-one-rule-match-the-repo'`), including its layering.
2. Draft the body and title per the template; sketches per `henia show 'issue.references.sketches'`.
3. Settle type, parent, and depends-on / blocks per `henia show 'issue.references.metadata'` before submitting. On update, read existing metadata with `issue verify <n>`; change only what the user asked.
4. Draft into `.tropos/issue/<n>-<type>-<slug>.md` via `issue draft <n> <type> "<title>"`; never `$TMPDIR`. `.tropos/issue/` holds drafts only; if `issue draft` warns it is not git-ignored, add `.tropos/` to the repository's `.gitignore`.
   - Create: `<n>` from `issue next`.
   - Update: save the live body first, `gh issue view <n> --json body -q .body > ".tropos/issue/<n>-<type>-<slug>.orig.md"`; when rewriting, show `diff ".tropos/issue/<n>-<type>-<slug>.orig.md" ".tropos/issue/<n>-<type>-<slug>.md"` before the gate.
5. Clear the [Review gate](#review-gate-before-publish).
6. Publish, then `issue verify <number>`:
   - Create: `issue create --type "<Feature|Task>" --title "..." --body-file ".tropos/issue/<next>-<type>-<slug>.md" [--parent <n>] [--depends-on <a,b>] [--blocks <c,d>]`. It renames the draft and `.tropos/peer/issue-<predicted>/` to the real number before applying edges.
   - Update: `issue edit <n> [--type "<Feature|Task>"] --body-file ".tropos/issue/<n>-<type>-<slug>.md" [--parent …] [--depends-on …] [--blocks …]`.
7. Apply edges not passed at publish with `issue parent` / `issue depends-on` / `issue blocks`.
8. When done, `issue purge [<n>]`. Report-directory and Git-state behavior: `peer path` interface (`henia show 'peer#report-layout'`).

## Review gate (before publish)

Publish nothing until the ensemble clears the result gate (`henia show 'review.reference.harnesses#results'`). Ensemble, overrides, compatibility, effort, and execution: peer routing contract (`henia show 'peer.reference.routing'`); registry, dispatch, and harness auth: :$peer.

1. Use the complete `peer defaults reviewers` ensemble unless the caller supplied a reviewer configuration.
2. In one message, dispatch `native` and `native-proxy` entries through the host and one backgrounded `issue review <full draft path>` for the `peer` entries (`--reviewers` for an explicit subset). An unavailable required execution class blocks the gate.
3. Give every reviewer the same embedded draft, canonical template, criteria, exact reviewer report schema (`henia show 'review.reference.report#reviewer-report'`), and verbatim finding bar (`henia show 'review.reference.finding-bar'`).
4. Read every successful report (malformed = unsuccessful); apply the finding bar, result gate, and review synthesis (`henia show 'review.reference.synthesis'`).
5. Fold admitted blocking findings into the draft and re-run the whole gate under canonical synthesis limits; each round mints a fresh `<run>`.

::::

## Verifying after submit

Run `issue verify <number>` and report issue URL, type, parent, depends-on (`blockedBy`), blocks (`blocking`). If a requested relationship did not resolve, stop and ask the user.

## Companion skills

- :$git — branch naming, commit prefixes.
- :$review — review checklist for drafts.

:::references
- `henia show 'issue.operations.pr'` — create a PR from the current branch, optionally linked to an issue.
- `henia show 'issue.references.template'` — section-by-section template structure.
- `henia show 'issue.references.metadata'` — type, parent, and dependency rules, and raw mutations.
- `henia show 'issue.references.sketches'` — patterns and anti-patterns for implementation sketches.
:::
