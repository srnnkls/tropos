---
shell: tests/scrut/fixture
---

# FAS rules

`fas eval` evaluates a Claude Code hook payload, `fixtures/hooks/bash.json` with the
command set, against `rules/fas` alone and
prints the context it injects, or `-` for none.

```scrut
$ rules="$TESTDIR/../../rules/fas"; \
> post() { jq -c --arg c "$1" '.tool_input.command = $c' "$TESTDIR/fixtures/hooks/bash.json" \
>   | fas eval --config "$rules" \
>   | jq -r '.hookSpecificOutput.additionalContext // "-"'; }
```

A push hands the agent its CI run.

```scrut
$ post 'git push -u origin feat/x'
Follow this push's CI run to completion: `gh run list --commit <pushed-sha>` for its runs, then `gh run watch <run-id> --exit-status` in the background.
Report the outcome; a red run is your next task: fix it by cause before reporting done.
```

```scrut
$ post 'cd repo && git -C . push' | head -1
Follow this push's CI run to completion: `gh run list --commit <pushed-sha>` for its runs, then `gh run watch <run-id> --exit-status` in the background.
```

A dry run, a branch deletion and other git commands start no run.

```scrut
$ for c in 'git push --dry-run' 'git push -n' 'git push origin --delete feat/x' 'git push -d origin feat/x' 'git status'; do post "$c"; done
-
-
-
-
-
```
