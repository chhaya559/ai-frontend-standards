# ESLint enforcement (optional)

ESLint checks rules automatically in every AI tool, so the written rules do not have to be remembered. Adding plugins or changing lint config is an L2 ask. Do not change a rule to silence a warning.

## Rules worth enforcing
| Rule (from `AGENTS.md`) | ESLint rule | Plugin |
|---|---|---|
| No hardcoded JSX text | `react/jsx-no-literals` | eslint-plugin-react |
| No `any` | `@typescript-eslint/no-explicit-any` | typescript-eslint |
| No `!` assertions | `@typescript-eslint/no-non-null-assertion` | typescript-eslint |
| No `@ts-ignore` | `@typescript-eslint/ban-ts-comment` | typescript-eslint |
| Redux Toolkit only | `no-restricted-imports` (zustand, mobx, recoil, jotai) | core |
| Hook dependencies | `react-hooks/exhaustive-deps` | eslint-plugin-react-hooks |
| Accessibility | `jsx-a11y/*` | eslint-plugin-jsx-a11y |

## Snippet (flat config; add to your existing config, do not replace it)
```js
{
  rules: {
    'react/jsx-no-literals': ['error', { noStrings: false }],
    '@typescript-eslint/no-explicit-any': 'error',
    '@typescript-eslint/no-non-null-assertion': 'error',
    'no-restricted-imports': ['error', { paths: ['zustand', 'mobx', 'recoil', 'jotai'].map((name) => ({ name, message: 'Redux Toolkit only' })) }],
  },
}
```

## Limits
- `jsx-no-literals` flags text between tags, not attribute text such as `placeholder="..."` or `aria-label="..."`; the written text rule still covers those. Check option names against your installed plugin version.
- React Native: use `react-native/no-raw-text` or the project's equivalent instead.
- ESLint cannot enforce test location, commits, or asking questions; those stay in `AGENTS.md`.
