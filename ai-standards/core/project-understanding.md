# Project understanding protocol

Run before non-trivial work. Scale effort to the task; a one-line style fix needs none of this.

1. Read `ai-standards/PROJECT.md`, README, and any contributing/architecture docs. Trust them over guesses.
2. Identify the stack from `package.json`, tsconfig, bundler/lint config. Do not assume a library is present.
3. Learn structure from the folder containing the target file and its siblings, not the whole tree.
4. Find the closest existing example of what you are building (component, hook, slice, service) and mirror it.
5. Search for reusable code before writing: components, hooks, utils, constants/enums, types, selectors, RTK Query endpoints.
6. Check the related tests and how they are written.
7. List ambiguities, missing info, and conflicts between the request and existing architecture.
8. Decide: proceed (L1), ask (L2), or request permission (L3).

Do not: scan the entire repo, read unrelated modules, or re-inspect files already read this session.
