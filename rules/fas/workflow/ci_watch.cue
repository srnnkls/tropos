package workflow

import (
	"github.com/srnnkls/fas/cue/bash"
	"github.com/srnnkls/fas/cue/hook"
	"github.com/srnnkls/fas/cue/tool"
)

ci_watch_after_push: {
	when: hook.#PostToolUse & tool.#Bash & (bash.#call & {
		#match: {
			command:    "git"
			subcommand: "push"
			flags: [...!~"^(-n|--dry-run|-d|--delete)$"]
		}
	})
	then: inject: {
		rule_id: "ci-watch-after-push"
		channel: "agent"
		text: """
			Follow this push's CI run to completion: `gh run list --commit <pushed-sha>` for its runs, then `gh run watch <run-id> --exit-status` in the background.
			Report the outcome; a red run is your next task: fix it by cause before reporting done.
			"""
	}
}
