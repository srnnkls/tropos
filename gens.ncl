let loqui = import loqui in
{
  gens = "0.5.1",
  registries = {
    loqui = {
      git = "github:srnnkls/loqui",
      version = "0.6",
    },
  },
}
& loqui.common
& loqui.agents
& {
  henia = {
    # henia.toml sets the harnesses; the package only lints.
    harnesses = [],
    # Projects fill most slots.
    lint.disable = loqui.agents.henia.lint.disable @ ["unprovided-slot"],
  },
  satz = {
    reading-paths =
      let skills = std.array.map (fun name => "skills/%{name}/**/*.md") in
      let dispatch = "skills/implement/reference/subagent-workflow.md" in
      {
        implement =
          skills ["dispatch", "validate", "implement", "continue", "loop", "code", "test", "strict-tdd", "scrut", "review", "peer", "git"],
        tester = skills ["test", "strict-tdd", "scrut"] @ [dispatch, "agents/tester.md", "skills/code/SKILL.md"],
        implementer = [
          dispatch,
          "agents/implementer.md",
          "skills/implement/reference/report.md",
          "skills/test/SKILL.md",
          "skills/code/SKILL.md",
        ],
        reviewer = skills ["review", "code"] @ [dispatch, "agents/reviewer.md", "skills/test/reference/failure-modes.md"],
        scope =
          skills ["scope", "clarify", "issue", "review", "peer", "git"]
          @ [dispatch, "skills/implement/SKILL.md", "skills/implement/reference/parallel-detection.md"],
        pr = skills ["pr", "tfcp", "tfcprr", "issue", "code", "review", "peer", "git"],
        debate = skills ["debate"],
        rsb = skills ["rsb", "adversarial"],
        sweep = skills ["sweep", "memex", "herdr"],
        skill = skills ["skill"] @ [".henia/skills/**/*.md"],
        shell = skills ["bash", "doc"],
      }
      # Every agent reads the global contract.
      |> std.record.map (fun _ pages => ["instructions/AGENTS.md"] @ pages),
    # A form each debate fills in, Summary and Conclusion included.
    exclude = ["skills/debate/templates/debate-scratchpad.md"],
    # Every session loads the contract whole.
    lint.config.over-budget.max-page."instructions/AGENTS.md" = 900,
  },
}
& {
  license.terms = 'MitOrApache2 { holder = "Sören Nikolaus", year = "2026" },
  hk.hooks = {
    pre-commit.steps.henia-lint = {
      glob = ["skills/**", "agents/**", "instructions/**", "henia.toml", "henia.lock"],
      check = "henia lint --strict",
    },
    pre-commit.steps.composition = {
      glob = ["skills/*/SKILL.md", "scripts/composition", "henia.toml", "henia.lock"],
      check = "scripts/composition --check",
      fix = "scripts/composition",
    },
    check.steps.test = { check = "mise run test", exclusive = true },
  },
}
& loqui.ci
& loqui.git
& {
  github-actions.workflow.jobs.gate.strategy.matrix.os = ["macos-latest"],
  github-actions.setup.bash = { name = "Install bash 5, which peer needs", run = "brew install bash" },
  github-actions.setup.henia = { name = "Fetch the locked skill packages", run = "henia sync" },
}
& loqui.cli
