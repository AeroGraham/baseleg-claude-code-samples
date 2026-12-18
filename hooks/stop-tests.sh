#!/bin/sh
# .claude/hooks/stop-tests.sh
# Run the tests when Claude Code tries to stop, and send it back
# while they fail, at most three times in a row.
input=$(cat)
cd "$CLAUDE_PROJECT_DIR" || exit 0
# Nothing changed, so there's nothing to test.
[ -z "$(git status --porcelain)" ] && exit 0
tries="${TMPDIR:-/tmp}/stop-tests-$(printf '%s' "$input" | jq -r .session_id)"
if npm test 1>&2; then
  rm -f "$tries"
  exit 0
fi
count=$(( $(cat "$tries" 2>/dev/null || echo 0) + 1 ))
if [ "$count" -gt 3 ]; then
  rm -f "$tries"
  exit 0
fi
echo "$count" > "$tries"
exit 2
