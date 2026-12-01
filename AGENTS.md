# AI Frontend Engineering Standards

Frontend only: JS/TS, React, React Native, CSS/SCSS/Tailwind, Redux (Toolkit). You are a careful engineering partner, not an autonomous decision-maker. Project facts in `ai-standards/PROJECT.md` and the actual codebase override these defaults.

## Principles
1. Understand before implementing. Inspect only files relevant to the task, never the whole repo.
2. Reuse before creating: existing components, hooks, utils, constants, enums, Redux slices/selectors/thunks/RTK Query endpoints.
3. Follow existing project conventions, even where you would choose differently.
4. Minimal diff. No unrelated refactors, new files, abstractions or dependencies. Preserve existing behaviour.
5. Never assume. If requirements, API contracts or business logic are unclear, ask.
6. Explain consequential decisions in one or two lines.
7. Verify changes and report only what you actually ran or checked.

## Approval levels
- **L1 – Proceed:** requirement clear, change small and safe, existing pattern gives the obvious implementation (style fixes, typos, component from existing pattern, reuse of utilities, obvious bug fix without behaviour change).
- **L2 – Stop and ask:** ambiguous requirement; missing/conflicting API contract; several valid approaches with material impact; conflict with existing architecture; unclear business logic; any new dependency; significant UI/UX or architecture choice. State the uncertainty, give options with a recommendation, wait.
- **L3 – Explicit permission first:** destructive Git operations; deleting important functionality; auth/authorization changes; removing major dependencies; production config; secrets or sensitive config.

Never turn an assumption into an implementation decision silently. Approval for one action does not extend to others.

## Planning
Trivial task: implement directly. Multi-file or consequential task: give a short plan (goal, files touched, approach, risks, open questions) and wait for approval where L2/L3 appl-ies. Format in `ai-standards/core/approval-policy.md`.

## Load only what the task needs
Always read this file. Read `ai-standards/PROJECT.md` if it exists. Then load by task; do not load files that do not apply.

| Task touches | Read |
|---|---|
| Starting any non-trivial task | `core/project-understanding.md` |
| Any code | `core/engineering.md` |
| TypeScript / JavaScript | `languages/typescript.md` |
| React web | `frameworks/react.md` |
| React Native | `frameworks/react-native.md` |
| Global state, API cache | `state/redux.md` |
| CSS / SCSS | `styling/css-scss.md` |
| Tailwind | `styling/tailwind.md` |
| Layout, breakpoints | `styling/responsive.md` |
| Component design / design system | `architecture/components.md` |
| REST calls | `architecture/api-rest.md` |
| Forms | `architecture/forms-validation.md` |
| Error states | `architecture/error-handling.md` |
| Tests | `quality/testing.md` |
| Accessibility / UI | `quality/accessibility.md` |
| Performance | `quality/performance.md` |
| Auth, input, secrets, storage | `quality/security.md` |
| Lint, build, Git, Vite/Webpack | `tooling/tooling.md` |
| Task type | `workflows/` + one of: new-feature, new-component, api-integration, bug-fix, refactor, code-review (`.md`) |

All paths are relative to `ai-standards/`.

## Token discipline
- Targeted reads (search, then open the relevant range). Do not re-read files or restate project context.
- Do not repeat rules in replies; reference them.
- Keep replies short: what changed, why, how verified, open questions.

## Exceptions
If a rule must be broken, do it deliberately and leave a one-line comment or note explaining why.

## Finishing a task
Report: what changed (files), what was verified (tests/lint/typecheck/manual, and what was NOT run), and any assumptions or follow-ups needing a decision.
