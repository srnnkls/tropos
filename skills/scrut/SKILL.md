---
name: scrut
description: Write readable scrut CLI tests in Markdown that run on real project files. Use when adding or reviewing scrut tests or other CLI snapshot tests.
metadata:
  type: domain
henia:
  targets:
    codex:
      openai:
        interface:
          display_name: Scrut
          short_description: Write scrut CLI tests on real project files
          default_prompt: Use $scrut to write the CLI test.
---

# Scrut

Write a scrut test as a Markdown document a reviewer reads top to bottom: prose states the behavior, each block shows the exact input and the expected output.

- Run every check on real files. Each project is a directory in `fixtures/<document>/` beside the document, copied into the working directory right before the check that uses it.
- A later state of a project is a directory of its own, named for what changed, holding only the files that differ; copy it over the project.
- Never write a config or data file from the document with a heredoc, `echo` or `printf`, and never edit one with `sed`, `perl` or a string template. Plain `git`, `mkdir`, `cp` and `mv` build the state around the files.
- Read results with their format's parser, `yq` for TOML and YAML and `jq` for JSON, or show a short file whole with `cat`.
- The fixture shell only makes the environment clean, stable and reproducible (isolated `HOME`, pinned config, fixed clock) and may define the helper that copies a project; it carries no test data.
- The document names that shell in its frontmatter, from the project's `scrut.dir` and `scrut.file`: `shell: tests/scrut/fixture` by default. It clears git's inherited repository variables and sets up the environment before every block, since scrut starts each block in a new shell: functions and variables carry over, an `unset` does not.
- A block runs exactly one command, which may span `>` continuation lines; any further `$` line is read as expected output and fails.
- Call the tool under test directly. No wrapper or checker script between the command and its output; assert on the real stdout and exit code (`[1]`), and append `2>&1` to assert on stderr.
- One behavior per check, its setup kept short enough to read with it. Prose between blocks says what the next block proves.
- Expected output is literal; mark only volatile lines, such as paths, times and versions, with a `(glob)` or `(regex)` suffix.
- Each file runs in its own temporary working directory; write there, never under `$TESTDIR`.

```scrut
$ cp -R "$TESTDIR/fixtures/check/pkg" . && tool check pkg
pkg/a.toml: OK
```

A name used twice fails.

```scrut
$ cp -R "$TESTDIR/fixtures/check/pkg.same-name/." pkg && tool check pkg 2>&1
pkg/b.toml: name `a` is taken by pkg/a.toml
[1]
```

Run one file with `scrut test <file>`; `scrut update <file>` only after reading the diff it proposes.
