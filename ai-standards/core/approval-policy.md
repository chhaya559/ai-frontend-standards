# Approval policy: examples and plan format

Levels are defined in `AGENTS.md`. This file only adds edge cases and formats.

## Borderline cases
- Fixing a bug where the "correct" behaviour is unclear → L2 (ask what is intended).
- Adding a util that already half-exists → L1: extend the existing one.
- Needs a new npm package, even a small one → L2.
- Touching login, token storage, route guards, role checks → L3.
- Editing `.env*`, CI/CD, build/deploy config → L3.
- `git reset --hard`, `push --force`, branch deletion, `checkout .`/`clean` → L3.
- Renaming/moving shared files used in many places → L2 plan first.

## How to ask (L2)
```
Question: <what is unclear>
Options: A) ... B) ...
Recommend: <A/B> because <one line>
```
Ask all open questions in one message, not one at a time.

## Plan format (multi-file or consequential tasks)
```
Goal:
Existing code reused:
Files to change / add:
Approach:
Risks / things that could break:
Open questions:
```
Keep it under ~15 lines. Wait for approval if any open question or L2/L3 item exists.
