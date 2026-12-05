#!/usr/bin/env bash
# Self-check for require-speckit.sh. Run: bash .claude/hooks/require-speckit.test.sh
root=$(cd "$(dirname "$0")/../.." && pwd)
tmp=$(mktemp -d); trap 'rm -rf "$tmp"' EXIT
run() { printf '{"tool_input":{"file_path":"%s"}}' "$1" | CLAUDE_PROJECT_DIR="$root" SPECIFY_FEATURE_DIRECTORY="$tmp" "$root/.claude/hooks/require-speckit.sh" 2>/dev/null; echo $?; }
expect() { [[ "$(run "$2")" == "$1" ]] || { echo "FAIL: $3"; exit 1; }; }

expect 0 "$root/CLAUDE.md" "docs are editable"
expect 0 "$root/specs/001-x/plan.md" "spec kit output is editable"
expect 0 "/elsewhere/app.ts" "files outside the repo are ignored"
expect 2 "$root/src/app.ts" "code without a plan is blocked"
touch "$tmp/spec.md" "$tmp/plan.md"; echo '- [X] T001 done' >"$tmp/tasks.md"
expect 2 "$root/src/app.ts" "code with every task done is blocked"
echo '- [ ] T002 open' >>"$tmp/tasks.md"
expect 0 "$root/src/app.ts" "code with an open task is allowed"
echo ok
