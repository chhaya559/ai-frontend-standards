# Testing

- Use the project's runner and setup (Jest or Vitest, React Testing Library; `@testing-library/react-native` for RN). Don't add frameworks (L2).
- Find similar existing tests and mirror their structure, naming, and mocks.
- Put tests in `src/__tests__/`, mirroring the source tree (`src/components/Button.tsx` -> `src/__tests__/components/Button.test.tsx`). Create the folder if missing. If PROJECT.md records a different existing test location, follow that.
- Test behaviour as the user sees it: query by role/label/text (`getByRole` first). Avoid testing implementation details, internal state, or snapshots of large trees.
- Use `userEvent` over `fireEvent`; use `findBy`/`waitFor` for async, never arbitrary timeouts.
- Mock at the network boundary (MSW if present) rather than mocking your own modules; reset mocks between tests.
- Redux: test with a real store or the project's `renderWithProviders` helper; test reducers/selectors as pure functions.
- Cover: happy path, loading, empty, error, and key edge cases of the changed behaviour.
- Add/update tests for what you change; don't rewrite unrelated tests. Fix the cause when a test fails; don't delete or loosen assertions to make it pass.
- Run the relevant tests (not necessarily the whole suite) and report the result truthfully. If you couldn't run them, say so.
