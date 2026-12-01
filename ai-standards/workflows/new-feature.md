# Workflow: new feature

1. Clarify: goal, acceptance criteria, designs, API contract. Missing → ask (L2) before coding.
2. Understand: follow `core/project-understanding.md`; find the closest existing feature to mirror.
3. Plan (multi-file = required; format in `core/approval-policy.md`). Wait for approval if there are open questions, a new dependency, or an architecture/UX choice.
4. Implement in small steps, reusing existing components, hooks, slices, and services. Load only the rule files you need.
5. Cover loading/empty/error states, accessibility, and responsiveness.
6. Add/update tests.
7. Verify: typecheck, lint, tests on touched code; manual check if possible.
8. Report: files changed, what was verified and what wasn't, open follow-ups.
