# CSS / SCSS

- Use the project's methodology (CSS Modules, BEM, styled-components, etc.). Don't introduce another.
- Reuse design tokens: CSS variables, SCSS variables/mixins, theme values. No hardcoded colors, spacing, font sizes, or z-index when a token exists.
- Keep specificity low: classes, not IDs or deep selectors. No `!important` without a one-line reason.
- SCSS: nest at most ~3 levels; use mixins/functions that already exist; `@use` over `@import` if the project uses modern Sass.
- Scope styles to the component; avoid global leakage and element selectors.
- Prefer `rem`/relative units for type and spacing; `px` for hairlines/borders.
- Layout with flex/grid, not floats or absolute positioning hacks.
- Visible `:focus-visible` styles; never remove outlines without a replacement.
- Respect `prefers-reduced-motion`; animate `transform`/`opacity`.
- Delete CSS you replace; don't leave unused rules.
