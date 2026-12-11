let loqui = import loqui in
{
  registries = {
    loqui = {
      git = "github:srnnkls/loqui",
    },
  },
}
& loqui.common
& {
  license = {
    terms = 'MitOrApache2 {
      holder = "Sören Nikolaus",
      year = "2026",
    },
  },
}
& { ci.workflow.jobs.gate.strategy.matrix.os = ["macos-latest"] }
& { ci.setup.bash = { name = "Install bash 5, which peer needs", run = "brew install bash" } }
