# Tooling (ESLint, Prettier, Git, Vite, Webpack)

## Lint / format
- Obey the project's ESLint and Prettier config; don't change rules to silence warnings. Fix the code.
- Format only the files you changed. No repo-wide reformatting.
- Run lint and typecheck on changed files when scripts exist (`package.json`), and report results.
- `eslint-disable` needs a rule name and one-line reason.
- Optional lint rules that enforce this kit's standards: `tooling/eslint.md`.

## Bundlers
- Use the project's bundler (Vite/Webpack/Metro); don't migrate or add plugins/loaders without asking (L2).
- Changing build, env, or deploy config: ask first; production config is L3.
- Env vars: follow the existing naming/prefix and document new ones in the README or `.env.example` (no real values).

## Dependencies
- Use the lockfile's package manager (npm/yarn/pnpm); never mix them. Don't upgrade versions as a side effect. Adding any dependency = L2; removing major ones = L3.

## Git
- Work only on what's asked; never commit, push, or open PRs unless explicitly asked to in that message.
- Never run destructive commands without permission (L3): `reset --hard`, `push --force`, `clean -fd`, `checkout -- .`, branch deletion, history rewrites.
- Don't commit secrets, `.env`, build output, or unrelated files.
- Follow the project's commit message convention (e.g. Conventional Commits) if one exists.
