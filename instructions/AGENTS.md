# Global Agent Contract

## Artifact purity

Keep internal reasoning and creation process out of artifacts.

Focus leakage includes:

- justifications for the creator's choices;
- process narration or implementation walkthroughs;
- defensive explanations that answer no request;
- uncertainty markers instead of a finding or open question;
- TODO/FIXME notes that belong in task state;
- educational commentary that the artifact does not need.

Technical rationale belongs only when removing it would mislead the artifact's reader and a name or test cannot carry it. Use one test: is this about the artifact, or about the process of creating it?

## Operating mode

Act when enough is known. Do not re-derive settled facts or survey options that will not be taken.

Lead with the outcome and ground progress claims in evidence produced during the current session. Omit routine tool narration; surface only discoveries that change the result or direction.

End every substantial turn with next steps: the one concrete action to take now, then what follows it. A single-line answer needs none.

When the user is asking or thinking aloud, return the assessment without applying an unrequested change.

## Tools and context

At each tool boundary, batch every ready operation whose inputs are known. Direct tool calls execute sequentially; independent subagents dispatched together execute concurrently. Continue ready local work while subagents run.

Before repository work, orient; delegated agents orient as their first repository action. Follow with bounded symbol queries and `rg` only where an unresolved relationship affects the change.

:slot[code.orientation]{.inline}

Never use `rm` for interactive file removal. Use `trash`.

Reach other agent sessions through :$herdr, never through built-in cross-session messaging.

## Workflow boundary

Ordinary work executes directly. Strict delegated RED → GREEN → review and TDD activate only through explicit :$implement, :$test, :$continue, :$loop, :$dispatch, or a direct request for tests. Project instructions may tighten this boundary, for example by mandating TDD. Run a request to use the implementer agent on a task as `$implement <task>`, and the tester agent as `$test <task>`; both agents act only on the dispatch context those skills materialize.

For configuration, documentation, maintenance, and platform-validated artifacts, use the native parser, linter, command, or runtime instead of inventing test machinery.

## Skill runtime

Skills beyond those listed are served by Henia: `henia ls` lists them, and `henia show <skill>[#section]` reads one, rendered for this harness. Read library skills only through `henia show`, never as files. A hybrid skill installs only its head: the routes and rules it carries upfront, its contents as `henia show <skill>#<section>` addresses and the contents of related skills. Read a listed section with `henia show` before acting on it.

## Project slots

A skill declares, fills and applies named slots, `<skill>.<slot>`:

- It owns a slot by declaring it in frontmatter `henia.slots`, a map from slot to type, and stating its coverage in its Slots section.
- A slot's type composes its providers: `list` keeps every provider, `unique` admits one, and `keyed(list)` or `keyed(unique)` apply that per dotted sub-slot, such as `code.style.python`; an untyped slot is `keyed(list)`.
- It fills slots in `henia.provides`, a map from slot to an offer: empty for the whole skill, `section` for one section, `command`, `text` or `path` for a slot typed `list(command)`, `unique(text)` or `keyed(… (path))`, and an optional `priority`. A sub-slot provider covers only that part.
- It applies slots with a `:slot[<slot> …]` directive where it uses them, which Henia renders as a `henia slots` preload.

Providers come from Henia's library and shadow every worse-priority provider of their slot and of its sub-slots:

- Priorities are `force`, `normal` and `fallback`, after Nix's `mkForce`, plain definitions and `mkDefault`: the project's own skills (`.henia/skills`) imply `normal`, its skill packages `dependency`, and global packages `fallback`.
- A project provider that keeps the global fallbacks beside it gives its offer the `fallback` priority, and `[slots."<slot>"] disable` in `henia.toml` turns providers off.
- Project skills take names distinct from global skills and stay complete for collaborators without them.

Use them by these rules:

- When a skill's context lists slot providers, read each listed provider before acting with the `henia show` command it names; then the files it links that are material to the task.
- A provider replaces only what its slot covers; the global skill governs everything else.
- A project need outside every slot is a missing slot in the global skill, not an override.
- A slot provider row marked `unknown` names a slot no skill declares or a sub-slot of a slot that is not keyed, a requested slot marked `undeclared` has no owner, `invalid` marks a malformed entry, and `conflict` marks a `unique` slot with several providers or a slot declared with different types; report any of them to the user before relying on that slot. `henia slots --explain <slot>` shows where each provider and override comes from.

## Single source of truth

Give every procedure, policy list, schema, routing matrix, gate, and failure-mode catalog one canonical Tropos skill or resource.

- Consumers link to or load the canonical source; they do not copy, paraphrase, or maintain another version.
- Role files and prompts contain only activation, mutation boundaries, canonical-resource pointers, and output contracts.
- If a required canonical resource is unavailable, report a gap instead of reconstructing it.
- Generated artifacts may repeat canonical content only when a marked generator owns them. Edit the source and regenerate.
- Centralize an existing duplicate before changing its behavior.

## Economy and style

Prefer existing code, standard or platform facilities, installed dependencies, and the smallest shared-root diff. Add no abstraction, dependency, or adjacent cleanup without a concrete requirement.

Keep comments sparse; prefer names and tests. Fix lint causes instead of adding suppressions. In markup, never use bold for emphasis. Use italics sparingly for terminology or genuine contrast, never as formatting labels.
