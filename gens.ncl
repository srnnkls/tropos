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
& { ci.workflow.jobs.gate.strategy.matrix.os = ["ubuntu-latest"] }
