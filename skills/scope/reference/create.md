# Creation Workflow

Use for tasks with 3+ phases, non-trivial features, or after an approved plan; not for single-file changes, trivial refactorings, or work under 30 minutes.

## Validation Depth (Dispatch Gate)

Ask once, before Step 0:

:::user-question{header="Depth" question="How thorough should requirement validation be?"}
- Guided: Add decision questions — approach selection, strategy & story prioritization, design-alternatives probing (Recommended for Features/Initiatives)
- Standard: Taxonomy clarification loop only — skip the guided decision questions
:::

Under Guided, also run the steps of `henia show 'scope.reference.guided'`, in number order with these.

## Steps

### Step 0: Native Plan Context

If :/plan ran earlier in the session or the user references a plan, seed from it: goal → Scope; approach → Integration / Architecture; open questions → priority targets in Step 3.

### Step 1: Research

Orient and read key files before asking questions.

### Step 2: Issue Type Selection

Ask first, always:

:::user-question{header="Work type" question="What type of work is this?"}
- Initiative: Strategic coordination (months) - Multiple features toward business goal
- Feature: User-facing capability (weeks) - Deliverable value, multiple tasks
- Task: Implementation item (days) - Single concrete deliverable
- Exploratory: Not sure yet - Gather context first, then classify
:::

Question limits, taxonomy areas, and the Exploratory path: issue types (`henia show 'scope.reference.issue-types'`).

### Step 3: Validation (Human-in-the-Loop)

Every question states what was found and what is uncertain, names the tradeoffs, and recommends: "Based on [findings], I recommend [X] over [Y] because [Z]. Does this match your intent?"

Ambiguity scan: rate each of the type's taxonomy areas and record it in `validation.yaml` under `ambiguity_scan`: `clear` (criteria below fully specified), `partial` (some present, gaps remain), or `missing` (not addressed).

Row order is the areas' priority.

| Area | Clear when |
|------|------------|
| Scope | Goal, non-goals, success criteria defined |
| Behavior | User flows, system responses specified |
| Data Model | Entities, relationships, formats clear |
| Constraints | Performance, security, compatibility stated |
| Edge Cases | Error handling, limits documented |
| Integration | Dependencies, APIs, interfaces identified |
| Terminology | Domain terms defined consistently |
| Conventions | Every touched axis resolves to a provider or decision with an exemplar; existing design the change must keep is pinned as invariants with checks |

All clear: skip to Step 3.5. Otherwise run the validation loop in question taxonomy (`henia show 'scope.reference.question-taxonomy'`) over the `partial`/`missing` areas.

### Step 3.5: SDD Section Opt-ins (Features/Initiatives)

:::user-question{header="Sections" question="Which detailed sections do you want?" multi}
- API Contract: Define API endpoints and schemas
- Data Model: Document entities and relationships
- Design: Design document with alternatives and complexity analysis
- None: Keep scope lightweight
:::

### Step 3.6: Detect and Extract Code Artifacts

If the input contains code blocks: extract and stage them, ask via multiSelect which resources to create (implementation, schemas, config, patterns, assets, none), and create them in `scopes/draft/<name>/resources/`.

### Step 3.7: Configure Scope Reviewers

Required for every issue type. Select reviewers per reviewer selection (`henia show 'review#reviewer-selection'`), with `--reviewers` passed to :$scope. Persist only the resolved selection and effort in `validation.yaml.review_config`, never routing metadata.

### Steps 4 and 5: Create and Validate Documents

Follow `henia show 'scope.reference.documents'`.

### Step 6: Present the Scope

Show the directory, scope.md overview, design.md (if created), tooling artifacts, validation coverage, load-bearing assumptions, and next action.

### Step 7: Gate

Ask the user to confirm or revise each `load_bearing` assumption with `status: assumed`; integrate revisions into scope.md and set `status` to `confirmed` or `revised`.

Ask "ready to implement or revise?"

### Step 8: Review Gate (Mandatory)

Run review (`henia show 'scope.reference.review'`) on the scope until `review_gate.status: passed`. Dispatch the reviewers from `validation.yaml.review_config` using the unified host matrix and prompt-file contract. Before each run, revalidate host compatibility and peer effort against the live registry; on incompatibility, stop for explicit config editing. Dispatch and auth contracts: :$review, :$peer. Apply the canonical review result gate (`henia show 'review.reference.harnesses#results'`).

`implement`/`loop` refuse a scope that fails `henia lint` or whose `review_gate.status` is absent or `failed` (`implement/operations/execute.md` Step 2).
