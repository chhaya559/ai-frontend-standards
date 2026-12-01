# AI Frontend Engineering Standards Kit

Copy-in standards that make AI coding assistants (Claude Code, Cursor, Copilot, Windsurf, Codex, Antigravity, others) write consistent frontend code, ask instead of assuming, and reuse what already exists. Scope: JS/TS, React, React Native, CSS/SCSS/Tailwind, Redux Toolkit. No npm package or CLI; this repo is the source of truth.

## Install (about 5 minutes)

1. Copy into your project root:
   - `AGENTS.md`
   - the `ai-standards/` folder
2. Copy the pointer file(s) for the tools your team uses:

   | Tool | Copy |
   |---|---|
   | Claude Code | `CLAUDE.md` |
   | Cursor | `.cursor/rules/frontend-standards.mdc` |
   | GitHub Copilot | `.github/copilot-instructions.md` |
   | Windsurf | `.windsurfrules` |
   | Codex, Antigravity, and other tools that read `AGENTS.md` | nothing extra |

   If your project already has one of these files, append the single pointer line instead of overwriting it.
3. Fill in `ai-standards/PROJECT.md` (stack, commands, key paths, exceptions). This is the most valuable step; it saves the AI from rediscovering your setup every task.
4. Delete rule files for tech you don't use (for example `react-native.md` in a web project) and remove their rows from the table in `AGENTS.md`.
5. Commit and use your assistant as normal.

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
  core/                   approval examples, project understanding, engineering principles
  languages/ frameworks/ state/ styling/ architecture/ quality/ tooling/   technology rules
  workflows/              new-feature, new-component, api-integration, bug-fix, refactor, code-review
```

## Verify it works
Ask the assistant: "Which standards files would you read to add a Redux-backed form field?" It should name `AGENTS.md`, `PROJECT.md`, `redux.md`, `forms-validation.md`, and the relevant workflow, and nothing else.

## Maintaining
- Change a rule in one place only. Never copy rules into pointer files.
- Keep rule files short (about 30 to 60 lines). If a rule is only relevant sometimes, give it its own file and an index row.
- Update by re-copying `AGENTS.md` and `ai-standards/` (except your `PROJECT.md`).
- Project-specific exceptions belong in `PROJECT.md`, not in edited rule files.
