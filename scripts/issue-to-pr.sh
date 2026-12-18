#!/usr/bin/env bash
# issue-to-pr.sh 123: one GitHub issue to a draft PR. Needs gh, jq, git and claude.
set -euo pipefail
N="$1"
ISSUE=$(gh issue view "$N" --json number,title,body,url)
TITLE=$(jq -r .title <<< "$ISSUE")
SLUG=$(tr -cs 'a-z0-9' '-' <<< "$(tr 'A-Z' 'a-z' <<< "$TITLE")" | cut -c1-40 | sed 's/-$//')

gh issue develop "$N" --name "issue-$N-$SLUG" --checkout
claude --permission-mode plan "Fix this GitHub issue. When the tests pass, commit on this branch.

#$N: $TITLE

$(jq -r .body <<< "$ISSUE")"

git push -u origin HEAD
gh pr create --draft --title "$TITLE" --body "Fixes #$N"
