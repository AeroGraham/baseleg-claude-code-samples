# invoice-demo

Totals invoices in US cents. Node 22, no dependencies.

## Commands
- `npm test` runs the tests. Run it before you say you're done.
- `npm run rates` rebuilds `src/generated/rates.js` from `data/rates.json`.

## Rules
- Never edit `src/generated/` by hand. Change `data/rates.json`, then run `npm run rates`.
- Amounts are integer cents. Never store money as a float.
- Don't add dependencies. If a task needs one, stop and say why.

## When you're done
- Say which files you changed and paste the last lines of `npm test`.
