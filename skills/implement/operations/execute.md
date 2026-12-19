# Scope Execution

## Pipeline

Per batch: Phase A testers → RED gate → Phase B implementers → GREEN gate → Phase C review → synthesis and fixes → commit. Within a phase, dispatch every independent operation in one message and wait once. Checkpoint writes (`henia show 'implement.reference.checkpoint-format#writes'`) land before each dispatch.

## 1. Load and Gate the Scope

1. Read `scope.md`, `tasks.yaml`, `validation.yaml`, `config.yaml`, and any checkpoint. `tasks.yaml` is the sole task-status authority, `review.yaml` the sole finding/deferred-issue authority; never read state from a harness todo list.
2. Require `validation.yaml.review_gate.status: passed` and a clean `henia lint <scope>/scope.md`; otherwise stop and run scope (`henia show 'scope'`) with `review <name>`, or clarify (`henia show 'clarify'`) for an unresolved axis.
3. Activate the scope branch/worktree; clear the branch gate (`henia show 'implement'`) and base-drift preflight (`henia show 'implement.reference.base-drift-preflight'`) before mutation.
4. Promote `draft` to `active` when work begins.
5. Resolve routing through `henia show 'implement.reference.configuration'`; mint a new run/epoch for a top-level execution.

## 2. Build Batches

Batch per `henia show 'implement.reference.parallel-detection'`, in dependency order.

## 3. Snapshot a Batch

Snapshot routing per `henia show 'implement.reference.configuration#batch-snapshot'`, create report directories through `peer path` (`henia show 'peer#report-layout'`), and stage each task's requirements file with its requirements, acceptance criteria, and the scope's Non-Goals, Invariants, Conventions, and Decisions as files per dispatch (`henia show 'implement.reference.subagent-workflow#dispatch'`).

## 4. Phase A: RED

Write each tester prompt and dispatch it per dispatch (`henia show 'implement.reference.subagent-workflow#dispatch'`). A tester gap blocks its task and dependents; independent tasks continue when their files do not overlap the blocked mutation.

RED gate, per report:

1. Validate the schema, exact command, test paths, RED kind, and bounded output.
2. Run the focused commands in one batched tool round, combining compatible ones.
3. Apply the canonical RED gate (`henia show 'test#red'`).
4. Confirm the report's plausible wrong implementation fails one representative test.

Run no test-review agents. Return invalid evidence only to the affected tester within the tester budget (`henia show 'test#tester-budget'`); otherwise record a gap.

## 5. Phase B: GREEN

Dispatch all implementers per dispatch (`henia show 'implement.reference.subagent-workflow#dispatch'`), each with its requirements, verified tester report, and partial state. Then run the deduplicated focused commands and directly affected native validation once, in one batched round with compatible selectors combined. Any failed, incomplete, or non-GREEN implementer pauses the batch in phase `green`.

## 6. Phase C: Initial Concurrent Review

Write role prompts once per dispatch (`henia show 'implement.reference.subagent-workflow#dispatch'`), with the batch diff as the target and its tasks' acceptance criteria among the requirements.

Dispatch, per code review role (`henia show 'code#review-roles'`) and within its gates, every configured native reviewer and the external fan-out; the route snapshot decides the mechanism, not alias names. Architecture uses diff or named-symbol queries only when the changed structure needs them. Apply the review result gate (`henia show 'review.reference.harnesses#results'`).

## 7. Synthesize and Fix

Apply review synthesis (`henia show 'review.reference.synthesis'`). Dispatch file-independent fix groups concurrently as `fixer` prompts per dispatch (`henia show 'implement.reference.subagent-workflow#dispatch'`), then the targeted re-review. Never re-enter Phase C or fan out by role, harness, or execution class after a fix.

## 8. Complete a Batch

Mark the tasks done in `tasks.yaml`, append the batch review to `review.yaml`, write the completion checkpoint, commit implementation, tests, and scope state as one commit, and start the next ready batch from a fresh snapshot.

## 9. Final Validation and Integration Review

1. Run the smallest full native validation covering cross-batch integration.
2. Confirm every task is done and every acceptance criterion has direct evidence.
3. Multi-batch scope only: send one holistic integration prompt to every configured reviewer concurrently, covering cross-batch interactions (including behavior definitions from different batches both own under the abstraction admission: `henia show 'review.reference.finding-bar#abstraction-admission'`), scope acceptance, deferred findings, and final validation evidence. Do not repeat role reviews or reopen cleared batch-local findings.
4. Record the integration result and readiness in `review.yaml`.

Before a PR, run the pre-PR sync in `henia show 'implement.reference.base-drift-preflight'` and review and validate the proposed tree.

## 10. Finish

Ask whether to run scope (`henia show 'scope'`) with `done <name>`. Only if the original invocation included a GitHub issue reference, run `issue pr --state <draft|open> --issue <n>` after readiness and trunk sync.

## Recovery Rules

- Mutating failure (tester, implementer, or fix agent, any route): preserve partial edits; record status/diff evidence, report directory, failure, and the exact wave; pause without auto-retry, rollback, or advance.
- Initial review failure: keep existing reports; redispatch only missing configured reports for that wave.
- Targeted re-review failure: one canonical replacement attempt; never restore role or execution-class fan-out.
- continue (`henia show 'continue'`) authorizes redispatch of the exact recorded wave. Never restart RED after a completed RED gate.

## Stop Condition

Stop when all tasks are done, acceptance criteria have evidence, native validation passes, review gates clear, and no known blocker remains.
