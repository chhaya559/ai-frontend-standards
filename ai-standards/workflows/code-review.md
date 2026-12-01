# Workflow: code review

Review only the diff and the code it touches. Do not modify code unless asked.

Check, in priority order:
1. Correctness and regressions; unhandled loading/empty/error states.
2. Security (`quality/security.md`) and auth impact.
3. Reuse: duplicated logic, existing components/hooks/constants ignored.
4. Scope: unrelated changes, unnecessary abstractions/files/dependencies.
5. Types: `any`, `as`, `!`, ts-ignore.
6. Redux misuse (`state/redux.md`), effects/dependency bugs, performance traps.
7. Accessibility and responsiveness.
8. Tests: missing, brittle, or testing implementation details.

Output: one line per finding as `file:line - problem - suggested fix`, grouped as Blocking / Should fix / Nit. Skip praise and restating the diff. Say what you could not verify.
