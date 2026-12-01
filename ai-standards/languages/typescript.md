# TypeScript / JavaScript

## TypeScript
- Respect the project's `tsconfig` strictness; never loosen it to make code compile.
- No `any`. Use `unknown` + narrowing for unknown data.
- Avoid `as` assertions and `!` non-null. Prefer type guards, `satisfies`, and proper generics. If an assertion is unavoidable, add a one-line reason.
- No `@ts-ignore`; if needed use `@ts-expect-error` with a reason.
- Prefer inferred types for locals; explicit types on exported functions, props, and API boundaries.
- Reuse existing types/enums; derive instead of duplicating (`Pick`, `Omit`, `ReturnType`, `z.infer`).
- Model states with discriminated unions rather than boolean flag combinations.
- Type API responses at the boundary; do not trust them as already-valid.

## JavaScript (and TS)
- `const` by default; no `var`. Strict equality. Optional chaining/nullish coalescing over manual checks.
- `async/await` with explicit error handling; never leave floating promises.
- Immutable updates (except inside Redux Toolkit reducers, where Immer handles it).
- Match the project's module style (ESM vs CJS) and import ordering.
- In a JS-only project, do not add TypeScript or JSDoc unless asked (L2).
