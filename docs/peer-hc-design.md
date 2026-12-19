# Peer dispatch on herdr-core

A peer round becomes one hc terminal: a coordinator that reports its round through OSC 7501, owns the peer terminals as its children, and publishes its manifest as an hc document. The caller waits on that one terminal, or not at all.

Target: hc 0.1.23, the installed signed release. Source: `herdrdev/herdr-core` at tag `v0.1.23`; differences on `main` are listed under [Version notes](#version-notes).

## Current shape

`_peer_hc_dispatch` (`skills/peer/scripts/peer`) runs once per route, as a background shell job of the fan-out:

1. `hc run --bg --no-notify` a generated `launch.sh` as a child of the caller.
2. `hc wait --timeout 60` for startup, then `hc send --wait --timeout $cap` with the assignment and a `PEER-REPORT-WRITTEN` reply request.
3. Poll for the report file, with a 10-second grace loop; `hc kill` and `hc rm` at the end.

Costs of that shape:

- Startup is a wait-then-send race that hc's template launch already solves (readiness on the first status report, settle retries, `first_message.sent`).
- The caller's terminal is the parent, so `hc wait --children` would include the caller's unrelated helpers; completion is tracked by shell jobs instead.
- The sentinel reply is requested and never read.
- hc mode has only `--cap`; the idle watchdog exists only headless. A capped peer is killed, never interrupted.
- The caller blocks in its shell tool for the whole round, unreachable by messages and child notes.
- Round progress is visible only as separate peer terminals; nothing summarizes the round.

## Primitives relied on

All verified against 0.1.23, by source or by a probe in the live core.

| Primitive | Behavior used |
|---|---|
| OSC 7501 from any program | `ESC ] 7501 ; state=…:id=…:kind=…:progress=…:app=…:title=<b64>:msg=<b64> ESC \`. No `id` sets the root record; `id=x` sets child record `x`; `state=clear` removes a record and its `x/…` subtree. A plain bash script reporting root and child records shows them in `hc get` (`status`, `records`). |
| Turns | `turn` rises each time the root leaves `working`; `hc wait <t>` ends on the first non-`working` root word. |
| Template launch | `terminal.run` with a template name runs its `command` through `sh -c`, waits for the first 7501 report (or quiet output with `ready: quiet`), up to 60 s with settle retries, then types body plus task; `first_message.sent` and `reason` report the outcome. |
| Launch-task accounting | A child with a sent launch task counts as working in `wait --children` until its turn advances past delivery, or it reports done, blocked or error, or exits; startup idle does not complete it. |
| Per-run environment | `terminal.run` `env` applies to template launches too. The CLI has no `--env`; the API does. A template with `command: exec "$PEER_LAUNCH"` and a per-run launcher wrapping claude in the read-only `sandbox-exec` profile reaches readiness (`first_message.sent: true`, `started: true`), finishes its turn as `done`, writes to the allowed stage directory, and is denied writes to the working tree. |
| `hc connect` | Bare JSON-RPC lines over stdin/stdout, no handshake needed; labels are a map. |
| Parent scoping | `parent` is explicit and independent of `caller`. `wait --children` takes any terminal's children. Children end with their parent unless `outlive_parent`. |
| First-message tagging | With an agent `caller`, the first message is wrapped as `<hc from="…" reach="hc send <caller> when done or stuck">`; without `caller` it goes in untagged. |
| Interrupt | `terminal.interrupt` presses esc for status-reporting programs and returns `stopped`, `exited`, `still_working` or `unknown`; it never escalates. |
| Documents | `doc.get`/`doc.set` on opaque JSON up to 1 MiB with compare-and-set versions (a stale write fails `conflict`); persisted; `hc events --doc 'prefix.*'` delivers each change. |
| Exit notes | A parent with notes on receives `<hc>t2 name exited (exit 0). Last lines: … Read: hc read t2</hc>` for a plain program that exits. |
| Event kinds | created, lost, restarted, keep, finished, removed, status, turn, title, labels, size, doc. There is no output-activity fact. |
| Machines | `run --on`, `file read/write --on`; `wait --children` aggregates children on every machine the parent started work on. |

## Design

### Round coordinator

`peer -d OUTDIR --peers …` starts `peer round` as an hc terminal through `terminal.run`:

- `name`: `peer-<subject>-<stage>`, so a duplicate round fails `name_taken` instead of running twice.
- `parent`: the caller's terminal; `caller` set, so the caller hears about it.
- `labels`: `source=peer`, `kind=round`, `round`, `ws`.
- `argv`: the deployed runner with the resolved selection, efforts, cap and prompt file; no shell line.

The coordinator is a plain program that reports status:

| Record | Written when | Content |
|---|---|---|
| root | start, every peer transition, end | `working` with `progress` = settled/total and `msg` "2/3 settled"; `blocked` with `kind` and `msg` naming the peer and `hc attach <t>` while any peer waits at a dialog; `done` or `error` at the end with the status counts |
| `<peer-id>` | every peer transition | `working`, `done` (`msg` = report path), `blocked` (`kind`), `error` (`msg` = status word: misconfig, auth, limit, stalled, error) |

The root mirrors a blocked peer itself, because 0.1.23 does not raise a child record's `blocked` to the terminal's status while a root record exists.

On exit the coordinator prints the manifest, `{peer-id}\t{status}\t{path}` per line, and exits with the existing fan-out codes. A caller with notes on gets that manifest as the exit note's last lines.

### Caller modes

- Foreground (default, current contract): after starting the coordinator, `peer` runs `hc wait <round>` until `reason: exit`, re-waiting on `timeout` check-ins and surfacing `blocked` on stderr. It then prints the manifest from the round document and exits with the coordinator's code. Stdout, statuses and exit codes stay as documented in `SKILL.md`.
- Detached (`--detach`): `peer` prints the round's address and returns at once. The caller keeps working and stays reachable; hc types a note when the round blocks, errors or exits, and `hc wait <round>` collects it on demand. Skills that fan out reviewers alongside native Tasks use this mode.

### Peer launch

One static template, written idempotently by `peer route sync` to `~/.config/herdr-core/templates/peer.md`:

```markdown
---
description: Tropos peer; launched by peer round only.
command: exec "$PEER_LAUNCH"
---
```

The body stays empty; the task carries the assignment. The coordinator launches each peer with `terminal.run`:

- `argv`: `["peer", "Read <prompt> in full and carry out exactly the assignment it contains. Write your complete report to <outfile>."]`
- `env`: `PEER_LAUNCH=<run_dir>/launch.sh`, the existing per-run launcher with its sandbox profile, harness flags, model and effort.
- `parent`: the coordinator; no `caller`, so the first message carries no `reach` and peers never type into the coordinator.
- `no_notify`: true.
- `name`: `<peer-id>-<stage>`; labels as today plus `round`.

`first_message.sent: false` maps to `blocked` with its `reason` when the terminal is live (a trust or approval dialog), and to `missing` when it exited before readiness. A harness that emits no 7501 report uses a second template, `peer-quiet`, with `ready: quiet`; the registry marks such routes `ready: quiet`.

claude, codex and omp (peer's `omp` harness) all report 7501 under hc. codex can report `idle` before its input accepts text: on a cold start the first message came back `sent: true, started: false` and never reached the prompt, and a repeat launch delivered it. So `started: false` gets one check: when the first wait returns `idle` at the launch turn and the screen's prompt line does not hold the task, the coordinator sends the task once more with `hc send --if idle`. Any other `started: false` is left to the normal completion path.

The `PEER-REPORT-WRITTEN` reply goes away. The report file stays the only payload.

### Completion

The coordinator loops on `hc wait <self> --children any --timeout <tick>`, which is scoped to its own peers. Per child in the reply:

| Child word or reason | Peer status |
|---|---|
| `done` or `idle` after its launch turn, report file non-empty | `ok` |
| same, report empty after a 10 s grace | `missing`, transcript saved to `{peer-id}.terminal.log` |
| `blocked` | record `blocked`; root `blocked`; keeps waiting, since a person may answer the dialog |
| `error` | `error`, after a transcript read |
| `exit` | `ok` if the report exists, else the harness's error class from its transcript |

Then the coordinator kills and removes the peer unless `PEER_HC_KEEP=1`, updates its records and the round document, and exits once every peer is settled.

### Stall and cap

hc reports no output activity, so the coordinator derives it on each wait check-in: a peer whose status word has not changed (`status_ms`) and whose screen hash (`terminal.read`, screen only) is unchanged for `--idle` seconds is stalled. The tick is the wait's own timeout, so no extra poll loop exists.

A stalled or capped peer gets `terminal.interrupt`. On `stopped`, the coordinator allows the grace period for a report write, then kills. On `still_working` or `unknown`, it kills at once. Either way the status is `stalled`, exit class 124, and a partial report never counts as `ok`.

### Round document

`doc.set peer.<subject>.<stage>.<run>` holds the manifest:

```json
{"round": "peer-auth-review", "outdir": ".tropos/peer/auth/r3/review",
 "peers": {"peer-gpt6.2-sol": {"terminal": "t9", "status": "ok", "report": ".../peer-gpt6.2-sol.yaml"}},
 "settled": 1, "total": 3}
```

The coordinator is its only writer. It writes with the version it last got back, so an unexpected `conflict` means a second writer and aborts the round. The foreground caller reads the final manifest from it. Editors and dashboards follow rounds with `hc events --doc 'peer.*'`, and the document survives a core restart. The coordinator deletes it (`value: null`) after a successful foreground collection; a detached round keeps it until `peer hc clean`.

### Lifetime and cleanup

- Peers end with the coordinator by default; `hc kill <round>` cancels a round completely.
- The coordinator ends with the caller's program, so an abandoned session leaves no peers running.
- `peer hc clean` kills settled `kind=round` terminals with their children and deletes their documents. A working or blocked round is spared, as today.

### Remote peers

An optional registry field `machine:` runs a route `--on` that machine. The coordinator stays local and copies the prompt with `hc file write --on`. The peer launches there through that machine's `peer` template, so `peer route sync --on <machine>` installs it. The coordinator fetches the report with `hc file read --on`. `wait --children` already aggregates across machines, so completion handling is unchanged. The read-only sandbox profile is built on the remote side by its launcher.

## Not adopted

- A gh-watch-style send layer. gh-watch is a long-lived plain program emitting many typed events; peers are agents whose completion hc already tracks, and their payload is a file.
- `reach` replies from peers. A tagged reply adds a second completion channel that can disagree with the file.
- `--keep` resume. Rounds are bounded by `--cap`; only pi publishes OSC 7577 resume today.

## Version notes

Relevant fixes on `main` after `v0.1.23`:

- `74d904e`: a blocked child record without a root record counts as blocked. The coordinator keeps a root record and mirrors blocked peers itself, so it works either way.
- `23bae62`: `wait --children any` returns at once when no child is busy. On 0.1.23 it waits for news or the timeout; the coordinator always has a working child until it exits, so it never reaches that case.
- `53ff0d0`: waits are cancelled when their caller disconnects. On 0.1.23 a killed foreground `peer` may leave its wait registered until the timeout; the round itself is unaffected.

## Open questions

- Whether the detached mode should become the default for review fan-out once the review skill collects rounds through `hc wait`.

## Migration

1. `peer route sync` writes the `peer` template (done); `peer-quiet` follows when a route needs it.
2. Add `peer round` (coordinator) and `--detach`; route the hc surface through it and keep `cli` headless unchanged.
3. Replace `_peer_hc_dispatch`'s run, wait and send sequence with the template launch; drop the sentinel.
4. Move the idle watchdog and interrupt-then-kill into the coordinator; extend `peer-hc-test` with a fake 7501-reporting harness.
5. Add the round document and `peer hc clean` support for it.
6. Add `machine:` routes last.
