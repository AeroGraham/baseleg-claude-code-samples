---
description: Write an implementation spec for one GitHub issue, without writing code. Use only when asked to spec a numbered issue.
argument-hint: [issue-number]
disable-model-invocation: true
allowed-tools: Bash(gh issue view *) Edit(specs/**)
---

Write an implementation spec for GitHub issue #$ARGUMENTS.

## The issue

!`gh issue view $ARGUMENTS`

## Comments

!`gh issue view $ARGUMENTS --comments`

## What to do

1. Read the code the issue touches, and its tests, before you write anything.
2. Write the spec to `specs/issue-$ARGUMENTS.md` with these sections:
   - **Objective**: what changes for the user, in two or three sentences.
   - **Assumptions**: every place the issue is unclear, and what you assumed.
   - **Plan**: the files to change, in order, and what changes in each.
   - **Tests**: the cases that prove it works, edge cases included.
   - **Out of scope**: what this issue doesn't ask for.
3. Don't change any code or tests, and don't commit. The spec is the whole job.
4. End with the spec's path and the one question you'd most want answered.
