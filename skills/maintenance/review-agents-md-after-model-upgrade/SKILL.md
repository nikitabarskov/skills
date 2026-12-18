---
name: review-agents-md-after-model-upgrade
description:
  "Re-test AGENTS.md on a new model and keep only the edits the results justify."
disable-model-invocation: true
---

## Trace the active instructions

Identify the target model, agent, working directory, and previous model if
known. Start with the requested AGENTS.md or the one governing the current
checkout. Trace the instructions the agent loads for the task, including global
defaults, repository rules, and nested overrides. Follow symlinks and explicit
pointers such as a README section. Record which source owns each rule.

Check discovery and precedence before blaming the model. A file the agent never
loads needs a different fix from a rule it reads and ignores. Identify other
agents, models, and projects that share the source. Keep edits within the
requested scope.

## Compare behavior

1. Start with reported failures, old model workarounds, or rules governing
   consequential actions. Use migration notes to form hypotheses. Preserve user
   preferences, repository conventions, required checks, and permission
   boundaries as acceptance criteria.
2. Choose a representative past task and a case that exposes the suspected
   weakness. Define the expected output, tool actions, and stopping point. For a
   nested rule, include a sibling directory where it should not apply.
3. Run the current instructions on the target model in a fresh session and an
   isolated workspace. Reproduce the instruction hierarchy and let the agent
   discover it normally. Keep the rule out of the task prompt. Use fixtures for
   external actions. Run the same cases on the previous model if available.
4. Change one rule in the isolated copy. Try deleting a suspected workaround.
   Start a fresh session with the same task, directory, tools, permissions, and
   reasoning settings. Repeat ambiguous results. Recheck affected scopes and
   shared agents or models before recommending a change.

## Decide and deliver

Keep the smallest edit that fixes an observed failure or simplifies a rule while
preserving required behavior. Retain the wording when evidence is inconclusive.
For an audit, propose edits. When revision is requested, edit the source that
owns the rule and verify the resulting diff.

Report the models, agents, and instruction sources tested, how the original and
candidate behaved, the decision, and any gaps. If the target model cannot run,
mark the review unverified and provide the cases and expected outcomes.
