# Universal engineering principles

## Code
- Readable over clever. Small functions with one responsibility; descriptive names.
- Separate concerns: UI components render; hooks hold UI logic; services talk to APIs; utils are pure.
- Abstract only after a real second use. Three similar lines beat a premature abstraction.
- No duplicated logic: search first, extend or reuse.
- Use existing constants/enums/theme tokens; no scattered magic strings or numbers.
- No dead code, commented-out code, stray `console.log`, or unused imports.
- No new dependency if the platform or an existing dependency does the job (new dependency = L2).

## Scope
- Change only what the task requires. Do not reformat or restyle untouched code.
- Preserve existing behaviour and public APIs unless the task says otherwise.
- Follow the project's conventions (naming, file layout, imports) even if imperfect; note improvements, don't apply them.

## Quality
- Type safety: see `languages/typescript.md`.
- Handle loading, empty, and error states for any async UI.
- Accessibility, performance, and security are part of done, not extras (`quality/*`).
- Add or update tests for behaviour you change (`quality/testing.md`).

## Comments
Comment the why, not the what. Document deliberate rule exceptions in one line.
