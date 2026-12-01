# Performance

Measure before optimizing. Don't add optimizations without a reason, and don't add them speculatively.

- Avoid unnecessary renders: narrow Redux selectors, stable props at expensive boundaries, state kept close to where it's used. Use `memo/useMemo/useCallback` only when a real cost or referential-equality need exists.
- Lists: virtualize large lists (existing lib or `FlatList` in RN); stable keys.
- Code-split routes and heavy components when the project supports it; lazy-load below-the-fold content.
- Bundle: check before adding a dependency (size, tree-shaking); import specific modules, not whole libraries (new dependency = L2).
- Images: correct format and size, lazy-loaded, with dimensions set to prevent layout shift.
- Network: avoid duplicate/waterfall requests; use RTK Query caching; debounce rapid inputs (search).
- Don't do heavy computation in render; move it to selectors, `useMemo` (if proven), or workers.
- Animate `transform`/`opacity`; avoid layout-thrashing reads/writes.
- Clean up subscriptions, timers, and listeners to prevent leaks.
- Web Vitals (LCP, INP, CLS) and RN startup/JS-thread time are the targets; report measurements if you took any.
