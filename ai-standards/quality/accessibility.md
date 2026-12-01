# Accessibility (target WCAG 2.2 AA)

- Semantic HTML first (`button`, `a`, `nav`, `main`, `ul`, headings in order); ARIA only when semantics aren't enough. Never `div onClick`.
- Everything operable by keyboard: logical tab order, visible focus, no traps; Esc closes overlays.
- Modals/menus: move focus in, trap it, restore it on close; use existing accessible primitives.
- Every interactive element and input has an accessible name; icon-only buttons need a label.
- Images: meaningful `alt`, or `alt=""` if decorative. Accessible names, `alt` and `aria-label` text come from the strings source like any other text.
- Color contrast at least 4.5:1 for text, 3:1 for UI components; don't convey meaning by color alone.
- Announce dynamic changes (`aria-live`, `role="alert"`) for errors and async status.
- Respect `prefers-reduced-motion`; no auto-playing motion/audio without controls.
- Zoom and font scaling must not break layout.
- React Native: `accessibilityLabel`, `accessibilityRole`, `accessibilityState`, adequate touch targets.
- Use the project's a11y lint rules/tests (`jsx-a11y`, `jest-axe`) if present, and report if you didn't run them.
