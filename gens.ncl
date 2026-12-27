let loqui = import loqui in
{
  gens = "0.3.2",
  registries = {
    loqui = {
      git = "github:srnnkls/loqui",
    },
  },
}
& loqui.common
& {
  license.terms = 'MitOrApache2 { holder = "Sören Nikolaus", year = "2026" },
  hk.hooks = {
    pre-commit.steps.henia-lint = {
      glob = ["skills/**", "agents/**", "instructions/**", "henia.toml", "henia.lock"],
      check = "henia lint",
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
