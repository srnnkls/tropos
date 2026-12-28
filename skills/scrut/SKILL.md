---
name: scrut
description: Write self-contained, readable scrut CLI tests in Markdown. Use when adding or reviewing scrut tests or other CLI snapshot tests.
metadata:
  type: domain
henia:
  targets:
    codex:
      openai:
        interface:
          display_name: Scrut
          short_description: Write self-contained scrut CLI tests
          default_prompt: Use $scrut to write the CLI test.
---

# Scrut

Write a scrut test as a Markdown document a reviewer reads top to bottom: prose states the behavior, each block shows the exact input and the expected output.

- Build every input inline, in a setup block right before the check that uses it: heredocs for files, plain `git`/`mkdir` for state. No data files beside the test.
- An external fixture may only make the environment clean, stable and reproducible (isolated `HOME`, pinned config, fixed clock); it carries no test data.
- The fixture runs as the document's shell, named in its frontmatter from the project's `scrut.dir` and `scrut.file`: `shell: tests/scrut/fixture` by default. It clears git's inherited repository variables and sets up the environment before every block; a sourced setup file lasts one block, since scrut starts each block in a fresh shell.
- A block runs exactly one command, which may span `>` continuation lines; any further `$` line is read as expected output and fails.
- Call the tool under test directly. No wrapper or checker script between the command and its output; assert on the real stdout and exit code (`[1]`), and append `2>&1` to assert on stderr.
- One behavior per check, its setup kept short enough to read with it. Prose between blocks says what the next block proves.
- Expected output is literal; mark only volatile lines, such as paths, times and versions, with a `(glob)` or `(regex)` suffix.
- Each file runs in its own temporary working directory; write there, never under `$TESTDIR`.

```scrut
$ mkdir pkg && cat > pkg/a.toml <<'TOML'
> name = "a"
> TOML
```

```scrut
$ tool check pkg
pkg/a.toml: OK
```

Run one file with `scrut test <file>`; `scrut update <file>` only after reading the diff it proposes.
