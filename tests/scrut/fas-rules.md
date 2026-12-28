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

`pre` evaluates the same payload before the command runs and prints why it is denied, or
`-` when it is not.

```scrut
$ pre() { jq -c --arg c "$1" 'del(.tool_response) | .hook_event_name = "PreToolUse" | .tool_input.command = $c' "$TESTDIR/fixtures/hooks/bash.json" \
>   | fas eval --config "$rules" \
>   | jq -r '.hookSpecificOutput.permissionDecisionReason // "-"'; }
```

A command that writes the global git config is denied. A `HOME` of its own does not
protect the user's file while `XDG_CONFIG_HOME` still points at it.

```scrut
$ pre 'export HOME=$PWD/home; git config --global user.name probe'
Writes the user's real git config.
In a test or probe, set GIT_CONFIG_GLOBAL=<file>; with HOME alone, git still follows XDG_CONFIG_HOME.
For a change to the user's own config, ask the user.
```

```scrut
$ for c in 'git -C repo config --global user.name "$(whoami)"' 'git config --global --add safe.directory /work' \
>   'git config set --global core.abbrev 12' 'git config --global --unset user.name'; do pre "$c" | head -1; done
Writes the user's real git config.
Writes the user's real git config.
Writes the user's real git config.
Writes the user's real git config.
```

So is a command that writes a script doing it.

```scrut
$ for line in 'git config --global url."$PWD/".insteadOf https://git.test/' 'mkdir home; git config --global core.abbrev 12' \
>   'git config --global --unset user.name'; do pre "$(printf "cat > probe.sh <<'EOF'\nset -e\n%s\nEOF\nbash probe.sh" "$line")" | head -1; done
Writes the user's real git config.
Writes the user's real git config.
Writes the user's real git config.
```

With a git config of its own, a command may write it.

```scrut
$ for c in 'GIT_CONFIG_GLOBAL=$PWD/gitconfig git config --global user.name probe' \
>   'export HOME=$PWD/home XDG_CONFIG_HOME=$PWD/home/.config; git config --global user.name probe'; do pre "$c"; done
-
-
```

Reading the global config, writing a repository's own and naming the command in text all pass.

```scrut
$ for c in 'git config --global user.name 2>/dev/null' 'git config --global --get-regexp ^url probe' 'git config get --global user.name' \
>   'git config user.name probe' 'git commit -m "test: keep git config --global user.name x out of probes"' \
>   "$(printf "cat > guide.md <<'EOF'\n$ git config --global user.name x\nEOF")"; do pre "$c"; done
-
-
-
-
-
-
```
