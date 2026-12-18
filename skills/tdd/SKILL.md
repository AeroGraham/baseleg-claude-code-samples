---
name: tdd
description: Build one behavior test-first. Writes the failing tests, shows them fail, commits them and stops for review.
disable-model-invocation: true
argument-hint: [behavior to add]
---

Build this test-first: $ARGUMENTS

1. Read the code and tests nearby, and find the command that runs the tests.
2. Write the tests for this behavior. If the function doesn't exist yet, add a stub so each test fails on its assertion, not on a missing import.
3. Run the tests and show me the failing output.
4. Commit the tests and the stub, with a message that starts "Failing tests:".
5. Stop. Don't write the code until I say the tests are right.

When I say go:

6. Write the simplest code that makes the tests pass. Don't change the tests. If a test looks wrong, stop and say why.
7. Run the tests and show me the passing output.
8. Refactor if it helps, and run the tests again.
