#!/usr/bin/env bash
# linear-ticket-to-pr.sh ENG-123: one Linear ticket to a draft PR. Needs curl, jq, git, gh and claude,
# and LINEAR_API_KEY in the environment (a personal API key from Linear's Security & access settings).
# Each step is a command from https://baseleg.dev/guides/claude-code-linear-tickets, in the guide's order.
set -euo pipefail
ID="$1"
: "${LINEAR_API_KEY:?Set LINEAR_API_KEY first: read -s LINEAR_API_KEY; export LINEAR_API_KEY}"

QUERY='query($id: String!) {
  issue(id: $id) { identifier title description url branchName }
}'

TICKET=$(jq -n --arg q "$QUERY" --arg id "$ID" '{query: $q, variables: {id: $id}}' \
  | curl -sf https://api.linear.app/graphql \
      -H "Content-Type: application/json" \
      -H "Authorization: $LINEAR_API_KEY" \
      --data @- \
  | jq -e '.data.issue')

BRANCH=$(jq -r .branchName <<< "$TICKET")
git fetch origin
git switch -c "$BRANCH" origin/main

claude --permission-mode plan "Implement this Linear ticket. When the tests pass, commit on this branch.

$(jq -r '"\(.identifier): \(.title)\n\n\(.description // "")"' <<< "$TICKET")"

git push -u origin "$BRANCH"
gh pr create --draft \
  --title "$(jq -r '"\(.identifier): \(.title)"' <<< "$TICKET")" \
  --body "Linear: $(jq -r .url <<< "$TICKET")"
