# Claude Code samples from baseleg.dev

Ready-to-use files for [Claude Code](https://code.claude.com/docs): hooks that run your tests before
it says it's done, a CLAUDE.md template, two skills, scripts that take a ticket to a draft pull
request, and permission settings for running it with nobody watching.

Each file comes from a guide on [baseleg.dev](https://baseleg.dev/guides), where it was run in a
scratch project before the guide went up. The guide explains what the file does, why, and what the
run showed. Copy what you need; it's MIT licensed.

## What's here

| Folder | What it is | Guide |
|---|---|---|
| [`hooks/`](hooks) | Stop hook that runs the tests and sends Claude Code back while they fail (a one-liner, and a script that gives up after three tries); format on edit; block `--no-verify`; run the tests before `git push` | [Claude Code hooks: run your tests before it's done](https://baseleg.dev/guides/claude-code-hooks), [How to get Claude Code to fix failing CI](https://baseleg.dev/guides/claude-code-fix-failing-ci) |
| [`claude-md/`](claude-md) | A CLAUDE.md template, and three examples from the guides | [CLAUDE.md best practices for Claude Code](https://baseleg.dev/guides/claude-md-best-practices), [Claude Code TDD](https://baseleg.dev/guides/claude-code-tdd) |
| [`skills/`](skills) | `/spec-ticket`: write a spec for one GitHub issue, no code. `/tdd`: write the failing tests, commit them, stop for review | [Claude Code skills: one command for every ticket](https://baseleg.dev/guides/claude-code-skills), [Claude Code TDD](https://baseleg.dev/guides/claude-code-tdd) |
| [`scripts/`](scripts) | `issue-to-pr.sh`: one GitHub issue to a draft PR. `linear-ticket-to-pr.sh`: one Linear ticket to a draft PR | [Claude Code GitHub issues: from an issue to a draft PR](https://baseleg.dev/guides/claude-code-github-issues), [Claude Code Linear integration: run Claude Code on your Linear tickets](https://baseleg.dev/guides/claude-code-linear-tickets) |
| [`permissions/`](permissions) | An allow and deny list for unattended runs, and one that lets Claude Code open pull requests but not merge them | [How to run Claude Code without permission prompts](https://baseleg.dev/guides/claude-code-unattended-permissions), [Stop an AI agent merging its own pull requests](https://baseleg.dev/guides/stop-ai-agent-merging-pull-requests) |
| [`github/`](github) | A repository ruleset for `main`: a pull request, one approval and a green `test` check before anything merges | [Stop an AI agent merging its own pull requests](https://baseleg.dev/guides/stop-ai-agent-merging-pull-requests) |
| [`prompts/`](prompts) | The prompt for fixing a failed CI run from its log, without touching the tests | [How to get Claude Code to fix failing CI](https://baseleg.dev/guides/claude-code-fix-failing-ci) |

## Using them

**Hooks and permissions** are `.claude/settings.json` fragments. Merge the `hooks` or `permissions`
key into your project's `.claude/settings.json` (shared with the team) or
`.claude/settings.local.json` (just you). The test commands say `npm test`: change them to your
project's. For the Stop hook script, copy `hooks/stop-tests.sh` to `.claude/hooks/`, make it
executable, and use `hooks/stop-tests.settings.json`. The hooks need `jq` and `git`.

**CLAUDE.md**: copy `claude-md/CLAUDE.md` to your repo's root and replace each `<…>`. Keep it short:
commands, rules the code can't show, and what "done" means.

**Skills**: copy a folder from `skills/` into `.claude/skills/`. The folder's name is the command, so
`skills/spec-ticket/` becomes `/spec-ticket 42`. Both are manual-only: Claude Code runs them when
you type them, never on its own.

**Scripts**: `./scripts/issue-to-pr.sh 123` or `./scripts/linear-ticket-to-pr.sh ENG-123`. Each makes
a branch, starts Claude Code in plan mode on the ticket, then pushes and opens a draft pull request
when the session ends. They need `gh`, `jq`, `git` and `claude`; the Linear one also needs `curl` and
a `LINEAR_API_KEY` ([how to get one](https://baseleg.dev/guides/linear-personal-api-key)).

Read a hook or a permission list before you use it. They run commands on your machine and decide
what Claude Code may do there.

## Who made this

I'm Nate, and I made [Baseleg](https://baseleg.dev), a Mac app that runs your own Claude Code on
Linear tickets or GitHub issues and opens a draft pull request for each, with a spec to approve
before any code and, by default, a pull request you merge yourself. These files are the pieces of that workflow
you can use by hand, without Baseleg.

Baseleg and this repository aren't made by or affiliated with Anthropic. Claude Code is
Anthropic's product. Found a problem in a file? Open an issue.
