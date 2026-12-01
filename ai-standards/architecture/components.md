# Components and design system

## Reuse first
Search the design system / shared components before building. Use existing Button, Input, Modal, etc., and their variants. Missing variant or component: extend the existing one if it fits; creating a new shared component is L2 when it affects the design system.

## Design
- One responsibility per component; split when a file mixes data fetching, logic, and large markup.
- Presentational vs container separation where the project does it; logic in hooks.
- Public API small and typed. Prefer composition (`children`, slots, compound components) over many boolean/config props.
- Extend native element props (`ComponentPropsWithoutRef`), forward `ref` when wrapping inputs/buttons if the project's React version/pattern needs it.
- Don't create a shared component for one use; start local, promote on the second real use.
- Keep styles and types with the component per project layout; tests go in the test folder (see `AGENTS.md`). Follow the project's naming and export style.

## UI states
Every data-driven component handles loading, empty, error, and disabled states.

## Design system
Use tokens (color, spacing, typography) not raw values. Don't restyle shared components per feature; ask if a one-off deviation is needed.
