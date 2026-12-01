# Workflow: new component

1. Search for an existing component or variant that does this. Reuse/extend if it fits.
2. Find the nearest similar component; copy its structure, naming, file layout, styling approach, and test style.
3. Check required: props contract, states (loading/empty/error/disabled), responsive behaviour, a11y. Ask if the design or behaviour is unspecified (L2).
4. Build: typed props, composition over flags, tokens over raw values, logic in a hook if non-trivial.
5. Keep it local to the feature unless there's a real second use (`architecture/components.md`).
6. Add tests for behaviour and a11y basics.
7. Verify and report (typecheck, lint, tests; not-run items stated).
