# Written by gens sync: what it wrote into each file, and where each value came from.
{
  ".github/workflows/ci.yml" = {
    record = {
      scheme = 'meros-1,
      entries = {
        "concurrency.cancel-in-progress" = { owned = "b5bea41b6c623f7c09f1bf24dcae58ebab3c0cdd90ad966bc43a45b44867e12b" },
        "concurrency.group" = { owned = "a54c088b6b140772bcd5d81f895caaa34f82a99be678dcf350ac4fd07ff47d69" },
        "jobs.gate.runs-on" = { owned = "143aa7b7add26b5b9dac6a97b3c390d5c93105c52bf6bb961bd28bc38176114a" },
        "jobs.gate.steps" = { owned = "c6fb092711c78284cc76b92677287643df99a2fd1dd1f25629e2b4de3ed8aa53" },
        "jobs.gate.strategy" = { owned = "9be0a2235f863d6b1a68a18de1b4cd955de42d4be1e2b7bcec2896e5461f3203" },
        "jobs.gate.timeout-minutes" = { owned = "624b60c58c9d8bfb6ff1886c2fd605d2adeb6ea4da576068201b6c6958ce93f4" },
        name = { owned = "ef173e6ef1eadabebf697a84c0c819b54cd6176f87a2d15098eb6316e5d84b12" },
        on = { owned = "8a324c0626f6d862860cca96e075031faea73ddbc51d230f2c6ea2d54088c164" },
        "permissions.contents" = { owned = "6f3658822a73dc4c1d09ba64a062d0d1ef89fb250f5f5923c3a1755c2f63b1db" },
      },
      containers = [
        "concurrency",
        "jobs",
        "jobs.gate",
        "permissions",
      ],
      comments = {
        "jobs.gate.steps" = [
          {
            within = [
              0,
              "uses",
            ],
            slot = "trailing",
            text = "v7.0.1",
          },
          {
            within = [
              1,
              "uses",
            ],
            slot = "trailing",
            text = "v5.4.0",
          },
        ],
      },
    },
    origins = {
      "concurrency.cancel-in-progress" = "ci/ci.outputs.\".github/workflows/ci.yml\".concurrency.cancel-in-progress",
      "concurrency.group" = "ci/ci.outputs.\".github/workflows/ci.yml\".concurrency.group",
      "jobs.gate.runs-on" = "ci/ci.outputs.\".github/workflows/ci.yml\".jobs.gate.runs-on",
      "jobs.gate.steps" = "ci/ci.outputs.\".github/workflows/ci.yml\".jobs.gate.steps",
      "jobs.gate.strategy" = "ci/ci.outputs.\".github/workflows/ci.yml\".jobs.gate.strategy",
      "jobs.gate.timeout-minutes" = "ci/ci.outputs.\".github/workflows/ci.yml\".jobs.gate.timeout-minutes",
      name = "ci/ci.outputs.\".github/workflows/ci.yml\".name",
      on = "ci/ci.outputs.\".github/workflows/ci.yml\".on",
      "permissions.contents" = "ci/ci.outputs.\".github/workflows/ci.yml\".permissions.contents",
    },
    registries = {
      ci = {
        registry = "loqui",
        commit = "613f0bbcd3a9f2598792655d254e027bc9f57b81",
      },
    },
    sources = {
      "jobs.gate.steps" = 'project,
      "jobs.gate.strategy" = 'project,
    },
    containers = {
      concurrency = 'Members,
      jobs = 'Members,
      "jobs.gate" = 'Members,
      permissions = 'Members,
    },
    created = true,
  },
  ".loqui/check-pins.py" = {
    registries = {
      mise = {
        registry = "loqui",
        commit = "613f0bbcd3a9f2598792655d254e027bc9f57b81",
      },
    },
    text = {
      hash = "480a2a784bb96e065e8f2ff06a92c99bc8c84e682a6010aff4eb955d80d99433",
      origin = "mise/mise.outputs.\".loqui/check-pins.py\"",
      source = 'registry,
    },
  },
  ".loqui/hk/gate.pkl" = {
    registries = {
      hk = {
        registry = "loqui",
        commit = "613f0bbcd3a9f2598792655d254e027bc9f57b81",
      },
    },
    text = {
      hash = "89b5abc4026932fe2e1499c1f3daafb3322799309baf262f4b85a0c1816c75df",
      origin = "hk/hk.gate",
      source = 'registry,
    },
  },
  ".loqui/hk/languages.pkl" = {
    registries = {
      hk = {
        registry = "loqui",
        commit = "613f0bbcd3a9f2598792655d254e027bc9f57b81",
      },
    },
    text = {
      hash = "14305b4e7b3bd3813d2e6f976e1134cb8ad808a167e33e0e5c15f0ed66891b15",
      origin = "hk/hk.outputs.\".loqui/hk/languages.pkl\"",
      source = 'registry,
    },
  },
  LICENSE-APACHE = {
    registries = {
      license = {
        registry = "loqui",
        commit = "613f0bbcd3a9f2598792655d254e027bc9f57b81",
      },
    },
    text = {
      hash = "827fc60bc7d35a2052b4e6a31fee65cbf674e9bdf6378198bb8f91f597f44d0a",
      seeded = true,
      origin = "license/license.outputs.LICENSE-APACHE",
      source = 'registry,
    },
  },
  LICENSE-MIT = {
    registries = {
      license = {
        registry = "loqui",
        commit = "613f0bbcd3a9f2598792655d254e027bc9f57b81",
      },
    },
    text = {
      hash = "131dc8c379491f0c8dfa0dfdab1a11c663f18cd3128a387390411ef82305f529",
      seeded = true,
      origin = "license/license.outputs.LICENSE-MIT",
      source = 'registry,
    },
  },
  "mise.toml" = {
    record = {
      scheme = 'meros-1,
      entries = {
        "hooks.postinstall" = { owned = "b6bf428965e777136c1b0aa4e4ff9d9a6c4c1b50ae743403b7ab6022f6a25249" },
        "settings.experimental" = { owned = "b5bea41b6c623f7c09f1bf24dcae58ebab3c0cdd90ad966bc43a45b44867e12b" },
        "tasks.\"loqui:gens\".description" = { owned = "7059cf147eff6945a7f409fd0a03792e95ede77113e512e09d3876ac0d6f8fbb" },
        "tasks.\"loqui:gens\".run" = { owned = "c5d4f1f34f4108d244d18595266d51354d039aeafdb028924fe9000f67065514" },
        "tasks.test.depends[=\"test:*\"]" = { owned = "7f99be9a0fcfe66dd13d5880341407a252bb8192c9b33ffc1434cec9839843c6" },
        "tasks.test.description" = { owned = "b92e650084b966e3007af37522cd4e76db61b293264ce28ddf0feeaf2911f89f" },
        "tools.hk" = { owned = "3b269e1ece970ba24802d56fa572af6ef4cd3bc14851156a20bd38ac16b527a0" },
        "tools.jactionlint" = { owned = "4da3a32e407f0547e5f68742271d356c7f9e8fd6a02e1dff1f1c58a6310690e7" },
        "tools.shellcheck" = { owned = "3b86e7201bc6023aba138a7b502b5a3d16d3bcc87fb95b1654b716a8a3ea2f6b" },
        "tools.uv" = { owned = "10002d4ecb244059bd44f5116c08e13293402c4fe56f26fa07acafb0ca99df2d" },
      },
      containers = [
        "hooks",
        "settings",
        "tasks.\"loqui:gens\"",
        "tasks.test",
        "tasks.test.depends",
      ],
    },
    origins = {
      "hooks.postinstall" = "mise/mise.hooks.postinstall",
      "settings.experimental" = "mise/mise.settings.experimental",
      "tasks.\"loqui:gens\".description" = "mise/mise.tasks.\"loqui:gens\".description",
      "tasks.\"loqui:gens\".run" = "mise/mise.tasks.\"loqui:gens\".run",
      "tasks.test.depends[=\"test:*\"]" = "mise/mise.tasks.test.depends",
      "tasks.test.description" = "mise/mise.tasks.test.description",
      "tools.hk" = "mise/mise.tools.hk",
      "tools.jactionlint" = "mise/mise.tools.jactionlint",
      "tools.shellcheck" = "mise/mise.tools.shellcheck",
      "tools.uv" = "mise/mise.tools.uv",
    },
    registries = {
      mise = {
        registry = "loqui",
        commit = "613f0bbcd3a9f2598792655d254e027bc9f57b81",
      },
    },
    containers = {
      hooks = 'Members,
      settings = 'Members,
      tasks = 'Members,
      "tasks.\"loqui:gens\"" = 'Members,
      "tasks.test" = 'Members,
      "tasks.test.depends" = 'Set,
      tools = 'Members,
    },
  },
}
