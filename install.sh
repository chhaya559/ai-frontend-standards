#!/usr/bin/env bash
# AI Frontend Standards Kit installer. Run it inside your project folder.
#   curl -fsSL https://raw.githubusercontent.com/chhaya559/ai-frontend-standards/main/install.sh | bash
# Never overwrites your files: existing pointer files get one line appended,
# and an existing ai-standards/PROJECT.md is kept. Re-run any time to update.
set -euo pipefail

REPO="${AI_STANDARDS_REPO:-https://github.com/chhaya559/ai-frontend-standards.git}"
REF=""; TOOLS=""; RN=""; STYLING=""; YES=0

usage() {
  cat <<'EOF'
Usage: install.sh [options]   (run inside your project folder)
  -y, --yes             accept detected defaults, no prompts
  --tools=LIST          claude,cursor,copilot,windsurf | all | none
  --react-native=y|n    include React Native rules
  --styling=VALUE       css | tailwind | both
  --ref=TAG             install a specific kit version (tag or branch)
EOF
}

die() { echo "Error: $*" >&2; exit 1; }

for a in "$@"; do
  case "$a" in
    -y|--yes) YES=1 ;;
    --tools=*) TOOLS="${a#*=}" ;;
    --react-native=*) RN="${a#*=}" ;;
    --styling=*) STYLING="${a#*=}" ;;
    --ref=*) REF="${a#*=}" ;;
    -h|--help) usage; exit 0 ;;
    *) usage >&2; die "unknown option: $a" ;;
  esac
done

WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

# --- locate the kit: local clone if run from one, otherwise download ---------
SRC=""
SELF="${BASH_SOURCE[0]:-}"
if [ -n "$SELF" ] && [ -f "$SELF" ]; then
  d="$(cd "$(dirname "$SELF")" && pwd)"
  if [ -f "$d/AGENTS.md" ] && [ -d "$d/ai-standards" ]; then SRC="$d"; fi
fi
if [ -z "$SRC" ]; then
  command -v git >/dev/null 2>&1 || die "git is required to download the kit"
  echo "Downloading kit..."
  if [ -n "$REF" ]; then
    git clone -q --depth 1 --branch "$REF" "$REPO" "$WORK/kit" || die "could not clone $REPO"
  else
    git clone -q --depth 1 "$REPO" "$WORK/kit" || die "could not clone $REPO"
  fi
  SRC="$WORK/kit"
fi
if [ "$PWD" = "$SRC" ]; then die "run this inside your project folder, not inside the kit"; fi
KIT_VERSION="$(git -C "$SRC" describe --tags --always 2>/dev/null || echo unknown)"

# --- prompts (read from the terminal so curl | bash works) ---------------------
HAVE_TTY=0
if [ "$YES" -eq 0 ] && ( : </dev/tty ) 2>/dev/null; then
  exec 3</dev/tty
  HAVE_TTY=1
fi
ask() { # prompt, default -> answer on stdout
  local a=""
  if [ "$HAVE_TTY" -eq 1 ]; then
    printf '%s [%s]: ' "$1" "$2" >&2
    read -r a <&3 || a=""
  fi
  echo "${a:-$2}"
}

# --- detect the project --------------------------------------------------------
has() { [ -f package.json ] && grep -q "\"$1\"" package.json; }

if [ ! -f package.json ]; then
  echo "Warning: no package.json here. Scaffold your app first (e.g. npm create vite@latest .)" >&2
  echo "because scaffolders can delete files that are already in the folder." >&2
  if [ "$HAVE_TTY" -eq 1 ]; then
    c="$(ask "Continue anyway? (y/n)" n)"
    case "$c" in y|Y|yes) ;; *) echo "Cancelled."; exit 1 ;; esac
  fi
fi

if has react-native; then def_rn=y; else def_rn=n; fi
if has tailwindcss; then def_style=tailwind; else def_style=css; fi
def_tools=""
[ -f CLAUDE.md ] && def_tools="$def_tools,claude"
[ -d .cursor ] && def_tools="$def_tools,cursor"
[ -f .github/copilot-instructions.md ] && def_tools="$def_tools,copilot"
[ -f .windsurfrules ] && def_tools="$def_tools,windsurf"
def_tools="${def_tools#,}"
[ -n "$def_tools" ] || def_tools="claude"

[ -n "$RN" ] || RN="$(ask "Does this project use React Native? (y/n)" "$def_rn")"
[ -n "$STYLING" ] || STYLING="$(ask "Styling: css (CSS/SCSS), tailwind, or both" "$def_style")"
[ -n "$TOOLS" ] || TOOLS="$(ask "AI tools (claude,cursor,copilot,windsurf | all | none; Codex/Antigravity need nothing)" "$def_tools")"

case "$RN" in y|Y|yes) RN=y ;; n|N|no) RN=n ;; *) die "--react-native must be y or n" ;; esac
case "$STYLING" in css|tailwind|both) ;; *) die "--styling must be css, tailwind or both" ;; esac
[ "$TOOLS" != all ] || TOOLS="claude,cursor,copilot,windsurf"
[ "$TOOLS" != none ] || TOOLS=""

# --- copy rule files -----------------------------------------------------------
KEEP_PROJECT=0
if [ -f ai-standards/PROJECT.md ]; then
  cp ai-standards/PROJECT.md "$WORK/PROJECT.keep"
  KEEP_PROJECT=1
fi
mkdir -p ai-standards
cp -R "$SRC/ai-standards/." ai-standards/
if [ "$KEEP_PROJECT" -eq 1 ]; then cp "$WORK/PROJECT.keep" ai-standards/PROJECT.md; fi
echo "$KIT_VERSION" > ai-standards/.kit-version

# --- AGENTS.md (never clobber a foreign one) -----------------------------------
AGENTS_DEST="AGENTS.md"
if [ -f AGENTS.md ] && ! head -1 AGENTS.md | grep -q "AI Frontend Engineering Standards"; then
  AGENTS_DEST="ai-standards/AGENTS.md"
  if ! grep -q "ai-standards/AGENTS.md" AGENTS.md; then
    printf '\n## Frontend standards\nAlso read and follow `ai-standards/AGENTS.md`.\n' >> AGENTS.md
  fi
  echo "  ~ existing AGENTS.md kept; appended a pointer to ai-standards/AGENTS.md"
fi
cp "$SRC/AGENTS.md" "$AGENTS_DEST"

# --- trim files to the chosen stack --------------------------------------------
trim() { # path relative to ai-standards/
  rm -f "ai-standards/$1"
  grep -vF "\`$1\`" "$AGENTS_DEST" > "$WORK/agents.tmp" || true
  cp "$WORK/agents.tmp" "$AGENTS_DEST"
}
if [ "$RN" = n ]; then trim frameworks/react-native.md; fi
if [ "$STYLING" = css ]; then trim styling/tailwind.md; fi
if [ "$STYLING" = tailwind ]; then trim styling/css-scss.md; fi

# --- pointer files for the chosen tools ----------------------------------------
POINTER='Read and follow `AGENTS.md` in the project root. It is the single source of truth; load the `ai-standards/` files it indexes only when relevant to the task.'
add_pointer() {
  local rel="$1"
  if [ -f "$rel" ]; then
    if grep -q "ai-standards" "$rel"; then
      echo "  = $rel already references the standards"
    else
      printf '\n%s\n' "$POINTER" >> "$rel"
      echo "  ~ appended pointer to existing $rel"
    fi
  else
    mkdir -p "$(dirname "$rel")"
    cp "$SRC/$rel" "$rel"
    echo "  + $rel"
  fi
}
IFS=',' read -r -a TOOL_LIST <<< "$TOOLS"
for t in ${TOOL_LIST[@]+"${TOOL_LIST[@]}"}; do
  case "$t" in
    claude) add_pointer CLAUDE.md ;;
    cursor) add_pointer .cursor/rules/frontend-standards.mdc ;;
    copilot) add_pointer .github/copilot-instructions.md ;;
    windsurf) add_pointer .windsurfrules ;;
    "") ;;
    *) echo "  ! unknown tool '$t' skipped" ;;
  esac
done

# --- generate PROJECT.md from package.json (only if there isn't one yet) -------
pm=npm
[ -f pnpm-lock.yaml ] && pm=pnpm
[ -f yarn.lock ] && pm=yarn
cmd() { if has "$1"; then echo "\`$pm run $1\`"; else echo "<fill in>"; fi; }
if has typescript || [ -f tsconfig.json ]; then lang=TypeScript; else lang=JavaScript; fi
if [ "$RN" = y ]; then platform="react-native"; fw="React Native"; else platform=web; fw=React; fi
if has vite; then bundler=Vite; elif has webpack; then bundler=Webpack; elif has expo; then bundler=Expo; else bundler="<fill in>"; fi
case "$STYLING" in css) style="CSS/SCSS" ;; tailwind) style="Tailwind CSS" ;; both) style="CSS/SCSS + Tailwind CSS" ;; esac
if has "@reduxjs/toolkit"; then state="Redux Toolkit"; else state="Redux Toolkit (not installed yet)"; fi
if has vitest; then runner=Vitest; elif has jest; then runner=Jest; else runner="<fill in>"; fi
if has "@testing-library/react" || has "@testing-library/react-native"; then rtl=" + React Testing Library"; else rtl=""; fi

if [ "$KEEP_PROJECT" -eq 0 ]; then
  cat > ai-standards/PROJECT.md <<EOF
# Project configuration

Generated by install.sh from package.json. Correct anything wrong and keep it short:
the AI reads this on every task.

## Stack
- Platform: $platform
- Language: $lang
- Framework: $fw
- Bundler: $bundler
- Styling: $style
- State: $state
- Tests: $runner$rtl
- Package manager: $pm

## Commands
- Lint: $(cmd lint)
- Typecheck: <fill in>
- Test: $(cmd test)
- Build: $(cmd build)

## Structure (key paths only)
- Shared components: <fill in or delete>
- Redux store/slices: <fill in or delete>
- API/services: <fill in or delete>

## Conventions that differ from the defaults
- <none>

## Off limits / needs approval
- <none>
EOF
fi

# --- summary --------------------------------------------------------------------
echo
echo "Kit $KIT_VERSION installed."
echo "  AGENTS.md        index + approval policy"
echo "  ai-standards/    $(find ai-standards -name '*.md' | wc -l | tr -d ' ') rule files (loaded only when needed)"
if [ "$KEEP_PROJECT" -eq 1 ]; then
  echo "  PROJECT.md       existing file kept"
else
  echo "  PROJECT.md       generated; fix the <fill in> items"
fi
echo
echo "Next: review ai-standards/PROJECT.md, commit, then start your AI assistant."
