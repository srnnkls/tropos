# Bounded Debugging

Find one reachable trigger and wrong outcome, then fix the narrowest shared source through the strict pipeline.

## Boundary

Orient per the Global Agent Contract's Tools and context section. Investigate only while it resolves a blocking unknown for the reported failure.

## 1. Reproduce

1. Read the actual error and directly relevant stack frames.
2. Run the smallest reliable reproducer once.
3. Record the trigger, observed wrong outcome, and responsible boundary.

If it does not reproduce, report the missing evidence and stop.

## 2. Diagnose

Apply `henia show 'implement.reference.root-cause-tracing'`.

## 3. Fix Through Strict TDD

1. Dispatch a tester for the minimal reproducer under the test skill (`henia show 'test'`) ceilings; verify RED once.
2. Dispatch an implementer for the narrowest shared fix; verify GREEN once.
3. Run one concurrent Phase C review wave.

## Stop Condition

Stop when the reproducer passes, directly affected native validation passes, review clears, and no known blocker remains. Defer adjacent anomalies, speculative hardening, broader telemetry, and confidence runs.

## Reference

- `henia show 'implement.reference.root-cause-tracing'` — bounded call-chain tracing
- `henia show 'review.reference.finding-bar'` — reachable-failure and sufficiency rules
