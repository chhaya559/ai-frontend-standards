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

<details><summary>Manual install (no script)</summary>

Copy `AGENTS.md` and `ai-standards/` into your project root, plus the pointer file for your tool (`CLAUDE.md`, `.cursor/rules/frontend-standards.mdc`, `.github/copilot-instructions.md` or `.windsurfrules`; Codex and Antigravity need none). Append the pointer line instead of overwriting existing files. Fill in `ai-standards/PROJECT.md`, delete unused rule files and their rows in the `AGENTS.md` table.
</details>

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
- Projects update by re-running `install.sh` (it keeps `PROJECT.md`).
- Project-specific exceptions belong in `PROJECT.md`, not in edited rule files.
