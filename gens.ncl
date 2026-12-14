let loqui = import loqui in
{
  registries = {
    loqui = {
      git = "github:srnnkls/loqui",
    },
  },
}
& loqui.common
& loqui.ci
& {
  license = {
    terms = 'MitOrApache2 {
      holder = "Sören Nikolaus",
      year = "2026",
    },
  },
}
& {
  hk.layers.tropos = {
    fast.henia-lint = {
      glob = ["skills/**", "agents/**", "instructions/**", "henia.toml", "henia.lock"],
      check = "henia lint",
    },
    heavy.test = { check = "mise run test", exclusive = true },
  },
}
& { github-actions.workflow.jobs.gate.strategy.matrix.os = ["macos-latest"] }
& { github-actions.setup.bash = { name = "Install bash 5, which peer needs", run = "brew install bash" } }
