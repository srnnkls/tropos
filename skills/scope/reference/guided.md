# Guided Scope Steps

Run a step only when its heading's condition holds; otherwise skip silently.

## Step 3.4: Propose Approaches

Never proceed on an unstated default:

:::user-question{header="Approach" question="Which approach should we take?"}
- Approach A: [brief] - Trade-off: [X]
- Approach B: [brief] - Trade-off: [Y]
- Approach C: [brief] - Trade-off: [Z]
:::

Mark your recommendation first. Drop options that add cost without clear value. Record the choice in `validation.yaml`; it becomes a Decisions entry in scope.md.

## Step 3.45: Initiative Strategy & Story Prioritization [Initiatives only]

:::user-question{header="User Stories" question="How should user stories be prioritized?"}
- MVP First: P1 delivers standalone value, P2/P3 incremental (Recommended)
- Parallel Tracks: Stories developed independently by different teams
- Sequential: Strict dependencies, complete in order
:::

:::user-question{header="Strategy" question="What implementation approach fits best?"}
- MVP First: Ship P1, iterate on P2/P3 from feedback (Recommended)
- Incremental: Each phase adds value, all planned upfront
- Parallel Team: Multiple workstreams, integration points defined
:::

Record both in `validation.yaml`; they populate User Stories and Decisions in scope.md.

## Step 3.55: Design Probing [when Design opt-in selected]

:::user-question{header="Alternatives" question="Were other approaches considered before this one?"}
- Yes, describe: I can list rejected alternatives and why
- Partially: Some were considered informally
- No: This is the first approach explored
- Skip: I'll fill in design.md directly
:::

Record the answer in `validation.yaml`; it seeds Alternatives in `design.md`.
