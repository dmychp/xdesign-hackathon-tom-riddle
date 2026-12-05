#!/usr/bin/env bash
# PreToolUse gate (Edit/Write/MultiEdit/NotebookEdit): a code edit in this repo needs an active
# Spec Kit feature (spec.md + plan.md + tasks.md with at least one open task). See CLAUDE.md.
block() {
  printf 'Blocked: %s\nCode changes go through Spec Kit + Ponytail (CLAUDE.md): /speckit-specify -> /speckit-plan -> /speckit-tasks -> /speckit-implement. For more work on an existing feature: update its spec, then /speckit-converge.\n' "$1" >&2
  exit 2
}

f=$(jq -r '.tool_input.file_path // .tool_input.notebook_path // empty') || block "jq is required by .claude/hooks/require-speckit.sh"
root="${CLAUDE_PROJECT_DIR:-$PWD}"

[[ "$f" == "$root"/* ]] || exit 0 # outside the repo (memory, scratchpad)
case "${f#"$root"/}" in
  specs/* | .specify/* | .claude/* | *.md) exit 0 ;; # specs, Spec Kit/Claude config and docs are not code
esac

out=$(SPECIFY_FEATURE_NO_PERSIST=1 "$root/.specify/scripts/bash/check-prerequisites.sh" --json --require-spec --require-tasks 2>&1) || block "$out"
tasks="$(jq -r .FEATURE_DIR <<<"$out" 2>/dev/null)/tasks.md"
grep -qE '^[[:space:]]*- \[ \]' "$tasks" 2>/dev/null || block "no open task in $tasks; this change is not planned yet."
