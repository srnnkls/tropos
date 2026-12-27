# Written by gens sync: what it wrote into each file, and where each value came from.
{
  ".github/settings.yml" = {
    record = {
      scheme = 'meros-1,
      entries = {
        "actions.can_approve_pull_request_reviews" = { owned = "b5bea41b6c623f7c09f1bf24dcae58ebab3c0cdd90ad966bc43a45b44867e12b" },
        "actions.default_workflow_permissions" = { owned = "6f3658822a73dc4c1d09ba64a062d0d1ef89fb250f5f5923c3a1755c2f63b1db" },
        rulesets = { owned = "8529d8f74c1acc89a8be6035c2f031609a967ce36fde2803f0b00af604053bf2" },
        version = { owned = "6b86b273ff34fce19d6b804eff5a3f5747ada4eaa22f1d49c01e52ddb7875b4b" },
      },
      containers = [
        "actions",
      ],
    },
    origins = {
      "actions.can_approve_pull_request_reviews" = "gh-settings/gh-settings.actions.can_approve_pull_request_reviews",
      "actions.default_workflow_permissions" = "gh-settings/gh-settings.actions.default_workflow_permissions",
      rulesets = "gh-settings/gh-settings.rulesets",
      version = "gh-settings/gh-settings.version",
    },
    registries = {
      gh-settings = {
        registry = "loqui",
        commit = "9a8402588d3ea84b6e66a3d5b35cf9adc2126cc7",
      },
    },
    created = true,
  },
  ".github/workflows/ci.yml" = {
    record = {
      scheme = 'meros-1,
      entries = {
        "concurrency.cancel-in-progress" = { owned = "b5bea41b6c623f7c09f1bf24dcae58ebab3c0cdd90ad966bc43a45b44867e12b" },
        "concurrency.group" = { owned = "a54c088b6b140772bcd5d81f895caaa34f82a99be678dcf350ac4fd07ff47d69" },
        "jobs.gate.env.MISE_LOCKED" = { owned = "391552c099c101b131feaf24c5795a6a15bc8ec82015424e0d2b4274a369a0bf" },
        "jobs.gate.env.MISE_LOCKED_SCOPES" = { owned = "471cacee86a419f75111098ba664eeb1e7db51b9436a9821c23851df5ed52c15" },
        "jobs.gate.runs-on" = { owned = "143aa7b7add26b5b9dac6a97b3c390d5c93105c52bf6bb961bd28bc38176114a" },
        "jobs.gate.steps" = { owned = "ca16100baf9dbf78e7069ec6f50657f3726936adf068ab35b91294a8f416a1d7" },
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
        "jobs.gate.env",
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
      "concurrency.cancel-in-progress" = "github-actions/github-actions.workflow.concurrency.cancel-in-progress",
      "concurrency.group" = "github-actions/github-actions.workflow.concurrency.group",
      "jobs.gate.env.MISE_LOCKED" = "github-actions/github-actions.workflow.jobs.gate.env.MISE_LOCKED",
      "jobs.gate.env.MISE_LOCKED_SCOPES" = "github-actions/github-actions.workflow.jobs.gate.env.MISE_LOCKED_SCOPES",
      "jobs.gate.runs-on" = "github-actions/github-actions.workflow.jobs.gate.runs-on",
      "jobs.gate.steps" = "github-actions/github-actions.outputs.\".github/workflows/ci.yml\".jobs.gate.steps",
      "jobs.gate.strategy" = "github-actions/github-actions.workflow.jobs.gate.strategy",
      "jobs.gate.timeout-minutes" = "github-actions/github-actions.workflow.jobs.gate.timeout-minutes",
      name = "github-actions/github-actions.workflow.name",
      on = "github-actions/github-actions.workflow.on",
      "permissions.contents" = "github-actions/github-actions.workflow.permissions.contents",
    },
    registries = {
      github-actions = {
        registry = "loqui",
        commit = "9a8402588d3ea84b6e66a3d5b35cf9adc2126cc7",
      },
    },
    sources = {
      "jobs.gate.steps" = 'project,
      "jobs.gate.strategy" = 'project,
    },
    created = true,
  },
  LICENSE-APACHE = {
    registries = {
      license = {
        registry = "loqui",
        commit = "9a8402588d3ea84b6e66a3d5b35cf9adc2126cc7",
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
        commit = "9a8402588d3ea84b6e66a3d5b35cf9adc2126cc7",
      },
    },
    text = {
      hash = "131dc8c379491f0c8dfa0dfdab1a11c663f18cd3128a387390411ef82305f529",
      seeded = true,
      origin = "license/license.outputs.LICENSE-MIT",
      source = 'registry,
    },
  },
  "hk.pkl" = {
    registries = {
      hk = {
        registry = "loqui",
        commit = "9a8402588d3ea84b6e66a3d5b35cf9adc2126cc7",
      },
    },
    text = {
      hash = "23ea0b195c9329c1fa2aadf11ff760a8dd18e4926131d867dd59e4f125def2c5",
      origin = "hk/hk.outputs.\"hk.pkl\"",
      source = 'project,
    },
  },
  "mise.toml" = {
    record = {
      scheme = 'meros-1,
      entries = {
        "hooks.postinstall" = { owned = "b6bf428965e777136c1b0aa4e4ff9d9a6c4c1b50ae743403b7ab6022f6a25249" },
        "settings.experimental" = { owned = "b5bea41b6c623f7c09f1bf24dcae58ebab3c0cdd90ad966bc43a45b44867e12b" },
        "settings.lockfile" = { owned = "b5bea41b6c623f7c09f1bf24dcae58ebab3c0cdd90ad966bc43a45b44867e12b" },
        "settings.lockfile_platforms[=\"linux-x64\"]" = { owned = "8def0d7e4a8dd04bd853afa8d981a0fad00544bc8fcf500a450912f130bab394" },
        "settings.lockfile_platforms[=\"macos-arm64\"]" = { owned = "b995fbcf0f43e0f868d64448ce086ce9b2be4840e5444a415c01ab493302c60f" },
        "tasks.test.depends[=\"test:*\"]" = { owned = "7f99be9a0fcfe66dd13d5880341407a252bb8192c9b33ffc1434cec9839843c6" },
        "tasks.test.description" = { owned = "b92e650084b966e3007af37522cd4e76db61b293264ce28ddf0feeaf2911f89f" },
        "tools.\"github:noirbizarre/gh-settings\"" = { owned = "a09e2d94133d00d7d72ce4dcb988afb0adf5e34fc0dd8068f9fd582899d63034" },
        "tools.arbitre" = { owned = "536c8d78e8a0acbef96c0881c0b313c1dc7090176417df5982b2c7c82423ca16" },
        "tools.hk" = { owned = "3b269e1ece970ba24802d56fa572af6ef4cd3bc14851156a20bd38ac16b527a0" },
        "tools.shellcheck" = { owned = "3b86e7201bc6023aba138a7b502b5a3d16d3bcc87fb95b1654b716a8a3ea2f6b" },
        "tools.uv" = { owned = "10002d4ecb244059bd44f5116c08e13293402c4fe56f26fa07acafb0ca99df2d" },
      },
      containers = [
        "hooks",
        "settings",
        "settings.lockfile_platforms",
        "tasks.test",
        "tasks.test.depends",
      ],
    },
    origins = {
      "hooks.postinstall" = "hk/hk.mise.hooks.postinstall",
      "settings.experimental" = "mise/mise.settings.experimental",
      "settings.lockfile" = "mise/mise.settings.lockfile",
      "settings.lockfile_platforms[=\"linux-x64\"]" = "mise/mise.settings.lockfile_platforms",
      "settings.lockfile_platforms[=\"macos-arm64\"]" = "mise/mise.settings.lockfile_platforms",
      "tasks.test.depends[=\"test:*\"]" = "mise/mise.tasks.test.depends",
      "tasks.test.description" = "mise/mise.tasks.test.description",
      "tools.\"github:noirbizarre/gh-settings\"" = "gh-settings/gh-settings.mise.tools.\"github:noirbizarre/gh-settings\"",
      "tools.arbitre" = "mise/mise.tools.arbitre",
      "tools.hk" = "hk/hk.mise.tools.hk",
      "tools.shellcheck" = "mise/mise.tools.shellcheck",
      "tools.uv" = "mise/mise.tools.uv",
    },
    registries = {
      gh-settings = {
        registry = "loqui",
        commit = "9a8402588d3ea84b6e66a3d5b35cf9adc2126cc7",
      },
      hk = {
        registry = "loqui",
        commit = "9a8402588d3ea84b6e66a3d5b35cf9adc2126cc7",
      },
      mise = {
        registry = "loqui",
        commit = "9a8402588d3ea84b6e66a3d5b35cf9adc2126cc7",
      },
    },
  },
  "tests/scrut/fixture" = {
    registries = {
      scrut = {
        registry = "loqui",
        commit = "9a8402588d3ea84b6e66a3d5b35cf9adc2126cc7",
      },
    },
    text = {
      hash = "6bff452f3d67ad6b4c6b59056701f71b8f35dd660dea3f7f14d26b50cd200028",
      origin = "scrut/scrut.outputs.\"tests/scrut/fixture\"",
      source = 'registry,
    },
  },
  "tests/scrut/fixture.md" = {
    registries = {
      scrut = {
        registry = "loqui",
        commit = "9a8402588d3ea84b6e66a3d5b35cf9adc2126cc7",
      },
    },
    text = {
      hash = "c7136cd74f133278d950940460bd69487cb8b5950c63c58724c511e45e615bb2",
      seeded = true,
      origin = "scrut/scrut.outputs.\"tests/scrut/fixture.md\"",
      source = 'registry,
    },
  },
}
