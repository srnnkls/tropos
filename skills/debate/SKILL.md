---
name: debate
description: Start structured red vs. blue team debates via subagents. Use when exploring a topic from multiple adversarial perspectives.
metadata:
  type: generic
henia:
  targets:
    claude:
      frontmatter:
        argument-hint: '[topic]'
    codex:
      openai:
        interface:
          display_name: Debate
          short_description: Apply the canonical debate skill workflow
          default_prompt: Use $debate for the requested task.
---

# Start Debate Skill

::::head

## Workflow

### Step 1: Initialize Debate

Slug the topic and a context of at most 3 words ("API Design" → `api-design`), create `.tropos/debate/` if missing, copy `henia show 'debate.templates.debate-scratchpad'` to `.tropos/debate/{topic}_{context}.md`.

### Step 2: Configure Teams

Ask the user:

:::user-question{header="Teams" question="Which additional teams should participate beyond Red and Blue?" multi}
- None: Just Red and Blue
- Green Team: Pragmatic/implementation focus
- Yellow Team: Risk/safety analysis
- Purple Team: Synthesis/integration bridge
:::

Then ask the stance of Red, Blue, and each selected team, offering the defaults of `henia show 'debate.reference#team-perspective-definitions'`. Write all stances to Team Positions.

### Step 3: Spawn Opening Arguments (Parallel)

Fill `henia show 'debate.templates.team-prompt'` once per team and launch all team subagents in one message using the harness's delegation mechanism.

### Step 4: Monitor and Moderate

1. Summarize the scratchpad's key points to the user.
2. Run the checks in reference.md#interventions (`henia show 'debate.reference#interventions'`) and write each failed check's intervention to Moderator Notes; fix a stalled debate per `henia show 'debate.reference#common-failure-modes'`.
3. Ask the user: advance to rebuttals, request a synthesis round, or conclude.

### Step 5: Rebuttal Round (Sequential)

Spawn active teams one at a time, Red → Blue → Green → Yellow → Purple, each instructed to answer specific opposing arguments.

### Step 6: Synthesis Round (Optional)

On request, spawn Purple (or all teams) to find common ground, irreconcilable differences, and compromises.

### Step 7: Conclude Debate

Write Conclusion (Summary per team, Agreements, Disagreements, Recommendations if any); set status "Completed". Done when every active team wrote its section for each round run, every intervention is in Moderator Notes, and the user chose each round transition.

::::
