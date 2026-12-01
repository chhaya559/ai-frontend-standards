# Workflow: bug fix

1. Reproduce or locate: get the steps, expected vs actual behaviour. If expected behaviour is unclear, ask (L2).
2. Find the root cause by reading the relevant code, not by guessing; don't patch symptoms.
3. Fix at the narrowest responsible layer. No refactors or unrelated cleanups in the same change.
4. Check other callers/usages of what you changed so nothing else breaks.
5. Add a regression test that fails before and passes after, when practical.
6. Verify: run the related tests, lint, typecheck.
7. Report: root cause, the fix, what was verified, anything similar noticed but left untouched.

If the fix needs a behaviour change, a new dependency, or touches auth/production config, stop and ask (L2/L3).
