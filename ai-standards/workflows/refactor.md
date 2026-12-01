# Workflow: refactor

1. Confirm the goal and boundary. Refactors are never "while I'm here"; unrequested ones are out of scope.
2. Ensure existing tests cover the behaviour; if not, add characterization tests first (or tell the user the risk).
3. Plan (multi-file = required): what moves, what stays, public API impact. Wide renames/moves → get approval (L2).
4. Change structure only, not behaviour. Small steps; keep tests green after each.
5. Update all imports/usages; remove code that becomes dead.
6. Verify typecheck, lint, tests; confirm no behaviour change.
7. Report what moved and anything intentionally left alone.
