# React (web)

- Function components and hooks only, unless the project still uses classes in that area.
- Local state (`useState`/`useReducer`) for component-local concerns; Redux only for shared/global state (`state/redux.md`). Do not lift state higher than needed.
- Derive values during render instead of syncing with `useEffect`. Effects are for external systems (subscriptions, DOM, network not covered by RTK Query).
- Effects: complete dependency arrays, cleanup for subscriptions/timers/listeners, no fetch races.
- Stable, unique `key`s; never array index for reorderable lists.
- Don't memoize (`memo`, `useMemo`, `useCallback`) by default; use when profiling or referential stability requires it (`quality/performance.md`).
- Extract custom hooks for reusable stateful logic; prefix `use`. Check for an existing hook first.
- Props: small, typed, explicit. Avoid prop drilling beyond ~2-3 levels (use composition or existing context/Redux).
- Composition over configuration booleans; pass `children`/slots.
- Controlled inputs for forms (see `architecture/forms-validation.md`).
- Respect the project's router, data-fetching, and SSR/CSR setup; do not introduce new ones.
- Code-split heavy routes with `lazy`/`Suspense` if the project already does so.
