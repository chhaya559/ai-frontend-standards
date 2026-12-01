# AI Frontend Engineering Standards Kit

Copy-in standards that make AI coding assistants (Claude Code, Cursor, Copilot, Windsurf, Codex, Antigravity, others) write consistent frontend code, ask instead of assuming, and reuse what already exists. Scope: JS/TS, React, React Native, CSS/SCSS/Tailwind, Redux Toolkit. No npm package; this repo is the source of truth and `install.sh` is a plain shell script.

## Install (one command)

Scaffold your app first (`npm create vite@latest .`, `npx create-expo-app`, etc.), because scaffolders can delete files already in the folder. Then, inside the project:

```bash
curl -fsSL https://raw.githubusercontent.com/chhaya559/ai-frontend-standards/main/install.sh | bash
```

It asks three questions with detected defaults (React Native? styling? which AI tools?), then:
- copies `AGENTS.md` and only the rule files that match your stack
- adds the pointer file for each tool you pick; existing files get one line appended, never overwritten
- generates `ai-standards/PROJECT.md` from your `package.json`

Afterwards: fix any `<fill in>` items in `ai-standards/PROJECT.md`, commit, and use your assistant as normal.

Options for scripts/CI: `--yes` (accept defaults), `--tools=claude,cursor`, `--react-native=y|n`, `--styling=css|tailwind|both`, `--ref=<tag>`.
**Update:** run the same command again. Rule files are refreshed; your `PROJECT.md` is kept.
**After installing more packages:** run it with `--refresh` (`curl ... | bash -s -- --refresh`). It updates the detected Stack and Commands in `PROJECT.md`, keeps your other sections and earlier choices, and removes files the kit no longer ships.

<details><summary>Manual install (no script)</summary>

Copy `AGENTS.md` and `ai-standards/` into your project root, plus the pointer file for your tool (`CLAUDE.md`, `.cursor/rules/frontend-standards.mdc`, `.github/copilot-instructions.md` or `.windsurfrules`; Codex and Antigravity need none). Append the pointer line instead of overwriting existing files. Fill in `ai-standards/PROJECT.md`, delete unused rule files and their rows in the `AGENTS.md` table.
</details>

## Defaults the kit enforces

Set in the "Non-negotiables" block of `AGENTS.md`; change them there if your team differs.
- **No hardcoded UI text in any file.** Text a user sees or hears (labels, buttons, placeholders, `aria-label`, `alt`, toasts, user-facing errors) comes from the project's strings source, in whatever form that source already uses. Logs, developer-only errors, test descriptions and code identifiers are not covered. If the project has no strings source, the AI asks once whether to use locales (i18n) or a plain strings file and proposes a layout, creates only what you approve, then records the choice in `PROJECT.md`.
- **Tests go in `src/__tests__/`, mirroring the source tree.** The AI creates the folder if it's missing; `PROJECT.md` can record a different existing location, which the AI then follows.
- **No commits.** The AI never commits, pushes or opens a PR unless you explicitly ask in that message. Read-only git is fine.
- Tests for changed behaviour, no `any`, no new dependency without asking first.

`install.sh` detects an existing i18n library, strings file or tests folder and records it in `PROJECT.md`.

## How it works

- `AGENTS.md` is the only file loaded on every task. It holds the principles, the approval policy, and an index.
- The assistant loads a file from `ai-standards/` only when the task needs it, so adding more rule files doesn't increase per-task tokens.
- Pointer files contain one line that sends each tool to `AGENTS.md`, so rules exist in one place.

### Approval levels
| Level | Meaning | Examples |
|---|---|---|
| L1 | Proceed | style fix, typo, component following an existing pattern |
| L2 | Stop and ask | ambiguous requirement, missing API contract, new dependency, architecture/UX choice |
| L3 | Explicit permission | destructive Git, auth changes, production config, secrets, deleting major features |

## Layout
```
AGENTS.md                 always loaded: principles, approval policy, index
CLAUDE.md, .windsurfrules, .github/copilot-instructions.md, .cursor/rules/   pointers
ai-standards/
  PROJECT.md              your project facts (fill in)
  core/                   approval examples, project understanding
  languages/ frameworks/ state/ styling/ architecture/ quality/ tooling/   technology rules
  workflows/              new-feature, new-component, api-integration, bug-fix, refactor, code-review
```

## Verify it works
Ask the assistant: "Which standards files would you read to add a Redux-backed form field?" It should name `AGENTS.md`, `PROJECT.md`, `redux.md`, `forms-validation.md`, and the relevant workflow, and nothing else.

## Maintaining
- Change a rule in one place only. Never copy rules into pointer files.
- Keep rule files short (about 30 to 60 lines). If a rule is only relevant sometimes, give it its own file and an index row.
- Projects update by re-running `install.sh` (it keeps `PROJECT.md`).
- Project-specific exceptions belong in `PROJECT.md`, not in edited rule files.
