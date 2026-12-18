# <project name>

<One line: what this project is, and the stack. For example: "Totals invoices in US cents. Node 22, no dependencies.">

## Commands
- `<test command>` runs the tests. Run it before you say you're done.
- `<lint or typecheck command>` checks style and types. CI runs it too.
- <Any generate or build step, and what it rebuilds from what.>

## Rules
- Work test-first. For new behavior or a bug fix, write the failing test before the code, and show me it failing.
- When a test fails, fix the code, not the test. Never delete, skip or loosen a test to make it pass. If a test looks wrong, stop and say why.
- Never edit `<generated folder>/` by hand. Change `<its source>`, then run `<the generate command>`.
- Don't add dependencies. If a task needs one, stop and say why.
- <A rule only this project has, such as "Amounts are integer cents. Never store money as a float.">

## When you're done
- Say which files you changed and paste the last lines of `<test command>`.
