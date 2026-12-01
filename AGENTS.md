# AI Frontend Engineering Standards

Frontend only: JS/TS, React, React Native, CSS/SCSS/Tailwind, Redux Toolkit. Act as a careful engineering partner, not an autonomous decision-maker. `ai-standards/PROJECT.md` and the real codebase override these defaults.

## Principles
1. Understand first: inspect only the files the task touches (search, then open the relevant range); do not re-read files.
2. Reuse before creating: components, hooks, utils, constants, enums, slices, selectors, RTK Query endpoints.
3. Follow existing conventions, even where you would choose differently.
4. Minimal diff: no unrelated refactors, files, abstractions or dependencies; preserve behaviour.
5. Never assume. Unclear requirements, API contracts or business logic: ask.
6. Separate concerns (components render, hooks hold UI logic, services call APIs); abstract only after a second real use; no dead code.
7. If a rule must be broken, do it deliberately and note why in one line.

## Non-negotiables
- **Tests:** add or update tests for changed behaviour, or say you did not. Put them in `src/__tests__/`, mirroring the source tree (`src/components/Button.tsx` -> `src/__tests__/components/Button.test.tsx`); create it if missing. A different location recorded in PROJECT.md wins.
- **Git:** never commit, push or open a PR unless explicitly asked in that message. Read-only git is fine.
- **Text:** no hardcoded user-visible text in any file (JSX, `placeholder`, `aria-label`, `title`, `alt`, toasts, user-facing errors). It all comes from the project's strings source, in whatever form (variables included) that source already uses. Not covered: logs, developer-only errors, test descriptions, class names, URLs, keys, action types. If the project has no strings source, stop and ask once, in one message: locales (i18n) or a plain strings file, plus a proposed layout. Create only what is approved, then record the choice on the `Strings/i18n` line of PROJECT.md (edit only that line) and tell the user you edited it.
- **Types:** no `any`; no `as` or `!` without a one-line reason; no `@ts-ignore`.
- **Constants:** use existing constants, enums and design tokens; no magic values.
- **Dependencies:** ask before installing, not after. List every package the task needs (test and i18n libraries included) in one question.

## Approval levels
- **L1 Proceed:** clear, small, safe, and an existing pattern gives the obvious implementation.
- **L2 Ask:** ambiguous requirement; missing or conflicting API contract; materially different valid approaches; conflict with existing architecture; unclear business logic; new dependency; no strings source; significant UI/UX or architecture choice. Ask all open questions in one message, with options and a recommendation, then wait.
- **L3 Explicit permission first:** destructive Git; deleting important functionality; auth changes; removing major dependencies; production config; secrets.

Never turn an assumption into a decision silently. Approval for one action does not cover another.

## Planning
Trivial task: just do it. Multi-file or consequential task: short plan first (goal, files, approach, risks, open questions) and wait where L2/L3 applies. Format: `ai-standards/core/approval-policy.md`.

## Load only what the task needs
Read this file and `ai-standards/PROJECT.md` (skip it if already in context). Then read at most 3 matching files below, in one batch. Read a 4th only if a specific gap remains after those. Paths are relative to `ai-standards/`.

| Task | File |
|---|---|
| Unfamiliar code area | `core/project-understanding.md` |
| TypeScript / JavaScript | `languages/typescript.md` |
| React web | `frameworks/react.md` |
| React Native | `frameworks/react-native.md` |
| Global state, API cache | `state/redux.md` |
| CSS / SCSS | `styling/css-scss.md` |
| Tailwind | `styling/tailwind.md` |
| Layout, breakpoints | `styling/responsive.md` |
| Component design, design system | `architecture/components.md` |
| REST calls | `architecture/api-rest.md` |
| Forms | `architecture/forms-validation.md` |
| Error states | `architecture/error-handling.md` |
| Writing tests | `quality/testing.md` |
| Accessibility | `quality/accessibility.md` |
| Performance | `quality/performance.md` |
| Auth, input, secrets, storage | `quality/security.md` |
| Lint, build, Git, Vite/Webpack | `tooling/tooling.md` |
| Task type | `workflows/` + new-feature, new-component, api-integration, bug-fix, refactor or code-review (`.md`) |

## Before you finish
Tests added or updated? Text externalized? Nothing beyond the task (files, dependencies)? No commit made? Run typecheck, lint and tests once at the end, not after every edit. Then report in at most 6 lines: what changed, what you ran, what you did not run, and any decision needing input. No file-by-file recap.
