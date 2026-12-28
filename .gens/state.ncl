# Written by gens sync: what it wrote into each file, and where each value came from.
{
  ".github/arbitre.yaml" = {
    record = {
      scheme = 'meros-1,
      entries = {
        "self-hosted-runner.labels[=\"mini\"]" = { owned = "0e35b86da19b45127d398a2df0b018e4e8277d948ac61dd23bebc374ce698592" },
      },
      containers = [
        "self-hosted-runner",
        "self-hosted-runner.labels",
      ],
    },
    origins = {
      "self-hosted-runner.labels[=\"mini\"]" = "arbitre/arbitre.outputs.\".github/arbitre.yaml\".self-hosted-runner.labels",
    },
    registries = {
      arbitre = {
        registry = "loqui",
        commit = "003becd662f1c7e7a78886002478942f189cfec9",
      },
    },
    sources = {
      "self-hosted-runner.labels[=\"mini\"]" = 'project,
    },
    created = true,
  },
  ".github/settings.yml" = {
    record = {
      scheme = 'meros-1,
      entries = {
        "actions.can_approve_pull_request_reviews" = { owned = "b5bea41b6c623f7c09f1bf24dcae58ebab3c0cdd90ad966bc43a45b44867e12b" },
        "actions.default_workflow_permissions" = { owned = "6f3658822a73dc4c1d09ba64a062d0d1ef89fb250f5f5923c3a1755c2f63b1db" },
        "rulesets[name=\"ci\"]" = { owned = "eb8b0f0d421f689aaf2b268ea54e0b012830c0842b61c8cbc4820f84e5c29d8e" },
        "rulesets[name=\"ci\"].bypass_actors" = { owned = "4f53cda18c2baa0c0354bb5f9a3ecbe5ed12ab4d8e11ba873c2f11161202b945" },
        "rulesets[name=\"ci\"].conditions" = { owned = "e7cd9f1f298c8048e74d304de6f73be077701353caa4cc0c01bd19e0ce5a376a" },
        "rulesets[name=\"ci\"].enforcement" = { owned = "db0fb2bf5ebc424454c3e11b5ee8bfb43af24a52e561aa49e94143831dc6fd93" },
        "rulesets[name=\"ci\"].rules[type=\"required_status_checks\"]" = { owned = "93cb6910f51f24cd3c4bdc4cb25a543fd547c677da98fceb6dcaf50df9148536" },
        "rulesets[name=\"ci\"].rules[type=\"required_status_checks\"].parameters" = { owned = "afea59bbd05f13fa02a0f7cbdc972999de3b3072c787aecf0b47e779fd29c297" },
        "rulesets[name=\"ci\"].target" = { owned = "fcce49047e714afffc4f1581b5ce472263ed7631521c9c8d5bcded98d3988d6d" },
        version = { owned = "6b86b273ff34fce19d6b804eff5a3f5747ada4eaa22f1d49c01e52ddb7875b4b" },
      },
      containers = [
        "actions",
        "rulesets",
        "rulesets[name=\"ci\"]",
        "rulesets[name=\"ci\"].rules",
        "rulesets[name=\"ci\"].rules[type=\"required_status_checks\"]",
      ],
    },
    origins = {
      "actions.can_approve_pull_request_reviews" = "gh-settings/gh-settings.actions.can_approve_pull_request_reviews",
      "actions.default_workflow_permissions" = "gh-settings/gh-settings.actions.default_workflow_permissions",
      "rulesets[name=\"ci\"]" = "gh-settings/gh-settings.rulesets.ci",
      "rulesets[name=\"ci\"].bypass_actors" = "gh-settings/gh-settings.rulesets.ci.bypass_actors",
      "rulesets[name=\"ci\"].conditions" = "gh-settings/gh-settings.rulesets.ci.conditions",
      "rulesets[name=\"ci\"].enforcement" = "gh-settings/gh-settings.rulesets.ci.enforcement",
      "rulesets[name=\"ci\"].rules[type=\"required_status_checks\"]" = "gh-settings/gh-settings.rulesets.ci.rules.required_status_checks",
      "rulesets[name=\"ci\"].rules[type=\"required_status_checks\"].parameters" = "gh-settings/gh-settings.rulesets.ci.rules.required_status_checks.parameters",
      "rulesets[name=\"ci\"].target" = "gh-settings/gh-settings.rulesets.ci.target",
      version = "gh-settings/gh-settings.version",
    },
    registries = {
      gh-settings = {
        registry = "loqui",
        commit = "003becd662f1c7e7a78886002478942f189cfec9",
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
        "jobs.gate.steps" = { owned = "409769115535cef95f9e181ff3421fe1fc971d3ab92668031ecff60724efca49" },
        "jobs.gate.strategy" = { owned = "d4afae5b67233bafe59776e7a195eb9de1a26e6346c72c3d22696e0184625346" },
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
        commit = "003becd662f1c7e7a78886002478942f189cfec9",
      },
    },
    sources = {
      "jobs.gate.steps" = 'project,
      "jobs.gate.strategy" = 'project,
    },
    created = true,
  },
  ".satz/lint/agents.md" = {
    registries = {
      satz = {
        registry = "loqui",
        commit = "003becd662f1c7e7a78886002478942f189cfec9",
      },
    },
    text = {
      hash = "359c954c3032bf4884928cf550c939dcf75d6a991f312f9d9acbe47e3a670fcf",
      origin = "satz/satz.outputs.\".satz/lint/agents.md\"",
      source = 'registry,
    },
  },
  LICENSE-APACHE = {
    registries = {
      license = {
        registry = "loqui",
        commit = "003becd662f1c7e7a78886002478942f189cfec9",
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
        commit = "003becd662f1c7e7a78886002478942f189cfec9",
      },
    },
    text = {
      hash = "131dc8c379491f0c8dfa0dfdab1a11c663f18cd3128a387390411ef82305f529",
      seeded = true,
      origin = "license/license.outputs.LICENSE-MIT",
      source = 'registry,
    },
  },
  "henia.toml" = {
    record = {
      scheme = 'meros-1,
      entries = {
        "lint.disable[=\"duplicate-content\"]" = { owned = "d91c76dde25744b7338d9e5aef5466426c6c440d4437700cb9101a529927a9b6" },
        "lint.disable[=\"duplicate-heading\"]" = { owned = "279fd28c3227d8512c460128478f40f80c1743504a8d4a12487479677efbb1b1" },
        "lint.disable[=\"unprovided-slot\"]" = { owned = "d6c9c01494cb4ee71c21bd4196cc762811f1b80095d48c10fa0b320872e782ca" },
      },
      containers = [
        "lint.disable",
      ],
    },
    origins = {
      "lint.disable[=\"duplicate-content\"]" = "henia/henia.outputs.\"henia.toml\".lint.disable",
      "lint.disable[=\"duplicate-heading\"]" = "henia/henia.outputs.\"henia.toml\".lint.disable",
      "lint.disable[=\"unprovided-slot\"]" = "henia/henia.outputs.\"henia.toml\".lint.disable",
    },
    registries = {
      henia = {
        registry = "loqui",
        commit = "003becd662f1c7e7a78886002478942f189cfec9",
      },
    },
    sources = {
      "lint.disable[=\"duplicate-content\"]" = 'project,
      "lint.disable[=\"duplicate-heading\"]" = 'project,
      "lint.disable[=\"unprovided-slot\"]" = 'project,
    },
  },
  "hk.pkl" = {
    registries = {
      hk = {
        registry = "loqui",
        commit = "003becd662f1c7e7a78886002478942f189cfec9",
      },
    },
    text = {
      hash = "bcea2ac3450dbffbf2fbcfd2ba17d52ddbf1936b55c8833b792f4b30b68a7458",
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
        "tools.\"github:srnnkls/satz\"" = { owned = "beb7795768ce14d3408406b11381cb9cea141cbd1f9c49b5ef99b4747fb0d5f9" },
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
      "tools.\"github:srnnkls/satz\"" = "satz/satz.outputs.\"mise.toml\".tools.\"github:srnnkls/satz\"",
      "tools.arbitre" = "mise/mise.tools.arbitre",
      "tools.hk" = "hk/hk.mise.tools.hk",
      "tools.shellcheck" = "mise/mise.tools.shellcheck",
      "tools.uv" = "mise/mise.tools.uv",
    },
    registries = {
      gh-settings = {
        registry = "loqui",
        commit = "003becd662f1c7e7a78886002478942f189cfec9",
      },
      hk = {
        registry = "loqui",
        commit = "003becd662f1c7e7a78886002478942f189cfec9",
      },
      mise = {
        registry = "loqui",
        commit = "003becd662f1c7e7a78886002478942f189cfec9",
      },
      satz = {
        registry = "loqui",
        commit = "003becd662f1c7e7a78886002478942f189cfec9",
      },
    },
  },
  "satz.toml" = {
    record = {
      scheme = 'meros-1,
      entries = {
        "lint.config.duplicate-content.min-words" = { owned = "ef2d127de37b942baad06145e54b0c619a1f22327b2ebbcfbec78f5564afe39d" },
        "lint.config.over-budget.max-page.\".md\"" = { owned = "284b7e6d788f363f910f7beb1910473e23ce9d6c871f1ce0f31f22a982d48ad4" },
        "lint.config.over-budget.max-page.\"instructions/AGENTS.md\"" = { owned = "bdc5d8a48c23897906b09a9a3680bd2e9c8b3121edbda36f949800f0959c8d55" },
        "lint.enable[=\"bold-emphasis\"]" = { owned = "24676b782b5022a39a285ab74daf159f4eb209562d694bf8cf1e5b99eef0fe95" },
        "lint.enable[=\"bold-run-in-head\"]" = { owned = "140d584ee063871c2116eaef576448815f20dff55bbe0f4c0ea983f1928e930c" },
        "lint.enable[=\"caps-emphasis\"]" = { owned = "08377aefcf17bd20bfde07038d4c1caa82b0fcf74bac6eb2bb207a19068d6c3a" },
      },
      containers = [
        "lint",
        "lint.config",
        "lint.config.duplicate-content",
        "lint.config.over-budget",
        "lint.config.over-budget.max-page",
        "lint.enable",
      ],
    },
    origins = {
      "lint.config.duplicate-content.min-words" = "satz/satz.outputs.\"satz.toml\".lint.config.duplicate-content.min-words",
      "lint.config.over-budget.max-page.\".md\"" = "satz/satz.outputs.\"satz.toml\".lint.config.over-budget.max-page.\".md\"",
      "lint.config.over-budget.max-page.\"instructions/AGENTS.md\"" = "satz/satz.outputs.\"satz.toml\".lint.config.over-budget.max-page.\"instructions/AGENTS.md\"",
      "lint.enable[=\"bold-emphasis\"]" = "satz/satz.outputs.\"satz.toml\".lint.enable",
      "lint.enable[=\"bold-run-in-head\"]" = "satz/satz.outputs.\"satz.toml\".lint.enable",
      "lint.enable[=\"caps-emphasis\"]" = "satz/satz.outputs.\"satz.toml\".lint.enable",
    },
    registries = {
      satz = {
        registry = "loqui",
        commit = "003becd662f1c7e7a78886002478942f189cfec9",
      },
    },
    sources = {
      "lint.config.over-budget.max-page.\"instructions/AGENTS.md\"" = 'project,
    },
    created = true,
  },
  "tests/scrut/fixture" = {
    registries = {
      scrut = {
        registry = "loqui",
        commit = "003becd662f1c7e7a78886002478942f189cfec9",
      },
    },
    text = {
      hash = "d546d2901f1527284ab0a9eced99950e25849290dc33e4815bad6292fc761576",
      origin = "scrut/scrut.outputs.\"tests/scrut/fixture\"",
      source = 'registry,
    },
  },
  "tests/scrut/fixture.md" = {
    registries = {
      scrut = {
        registry = "loqui",
        commit = "003becd662f1c7e7a78886002478942f189cfec9",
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
