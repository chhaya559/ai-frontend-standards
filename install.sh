#!/usr/bin/env bash
# AI Frontend Standards Kit installer. Run it inside your project folder.
#   curl -fsSL https://raw.githubusercontent.com/chhaya559/ai-frontend-standards/main/install.sh | bash
# Never overwrites your files: existing pointer files get one line appended,
# and an existing ai-standards/PROJECT.md is kept. Re-run any time to update.
set -euo pipefail

REPO="${AI_STANDARDS_REPO:-https://github.com/chhaya559/ai-frontend-standards.git}"
REF=""; TOOLS=""; RN=""; STYLING=""; YES=0; REFRESH=0

usage() {
  cat <<'EOF'
Usage: install.sh [options]   (run inside your project folder)
  -y, --yes             accept detected defaults, no prompts
  --refresh             update kit files and the detected stack in PROJECT.md,
                        keeping your earlier choices (implies --yes)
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
    --refresh) REFRESH=1; YES=1 ;;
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
find_one() { # first match under src/, empty if none
  [ -d src ] || return 0
  find src -maxdepth 4 "$@" 2>/dev/null | head -n 1 || true
}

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
if [ "$REFRESH" -eq 1 ] && [ -d ai-standards ]; then
  # keep the choices made at the first install
  if [ -f ai-standards/frameworks/react-native.md ]; then def_rn=y; else def_rn=n; fi
  has_tw=0; has_css=0
  if [ -f ai-standards/styling/tailwind.md ]; then has_tw=1; fi
  if [ -f ai-standards/styling/css-scss.md ]; then has_css=1; fi
  if [ "$has_tw" -eq 1 ] && [ "$has_css" -eq 1 ]; then def_style=both
  elif [ "$has_tw" -eq 1 ]; then def_style=tailwind
  else def_style=css; fi
fi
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
# files the kit no longer ships
rm -f ai-standards/core/engineering.md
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
add_pointer() { # path [text to append when the file already exists]
  local rel="$1" text="${2:-$POINTER}"
  if [ -f "$rel" ]; then
    if grep -q "AGENTS.md" "$rel"; then
      echo "  = $rel already points to AGENTS.md"
    else
      printf '\n%s\n' "$text" >> "$rel"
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
    claude) add_pointer CLAUDE.md "@AGENTS.md
@ai-standards/PROJECT.md" ;;
    cursor) add_pointer .cursor/rules/frontend-standards.mdc ;;
    copilot) add_pointer .github/copilot-instructions.md ;;
    windsurf) add_pointer .windsurfrules ;;
    "") ;;
    *) echo "  ! unknown tool '$t' skipped" ;;
  esac
done

# --- detect the stack and (re)generate PROJECT.md ------------------------------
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

strings_src="none yet (the AI will ask once, then record the answer here)"
found_dir="$(find_one -type d \( -name locales -o -name i18n \))"
found_file="$(find_one -type f \( -name 'strings.js' -o -name 'strings.ts' -o -name 'strings.json' \))"
if has i18next || has react-i18next || has react-intl || has "@lingui/core" || has expo-localization; then
  strings_src="i18n library in package.json (follow the existing setup)"
elif [ -n "$found_dir" ]; then strings_src="existing: $found_dir (use it)"
elif [ -n "$found_file" ]; then strings_src="existing: $found_file (use it)"
fi
found_tests="$(find_one -type d \( -name __tests__ -o -name tests \))"
found_colocated="$(find_one -type f \( -name '*.test.*' -o -name '*.spec.*' \))"
if [ -n "$found_tests" ]; then test_loc="existing: $found_tests (follow it)"
elif [ -n "$found_colocated" ]; then test_loc="existing tests sit next to source files (follow that)"
else test_loc="src/__tests__/ mirroring src/ (default)"; fi

cat > "$WORK/stack.md" <<EOF
## Stack
- Platform: $platform
- Language: $lang
- Framework: $fw
- Bundler: $bundler
- Styling: $style
- State: $state
- Tests: $runner$rtl
- Package manager: $pm
- Strings/i18n: $strings_src
- Test location: $test_loc

## Commands
- Lint: $(cmd lint)
- Typecheck: <fill in>
- Test: $(cmd test)
- Build: $(cmd build)

EOF

PROJECT_NOTE="existing file kept (run install.sh --refresh to update the detected stack)"
if [ "$KEEP_PROJECT" -eq 0 ]; then
  {
    cat <<EOF
# Project configuration

Generated by install.sh from package.json. Correct anything wrong and keep it short:
the AI reads this on every task.

EOF
    cat "$WORK/stack.md"
    cat <<EOF
## Structure (key paths only)
- Shared components: <fill in or delete>
- Redux store/slices: <fill in or delete>
- API/services: <fill in or delete>

## Conventions that differ from the defaults
- <none>

## Off limits / needs approval
- <none>
EOF
  } > ai-standards/PROJECT.md
  PROJECT_NOTE="generated; fix the <fill in> items"
elif [ "$REFRESH" -eq 1 ]; then
  if grep -q '^## Stack' ai-standards/PROJECT.md && grep -q '^## Structure' ai-standards/PROJECT.md; then
    awk -v blk="$WORK/stack.md" '
      /^## Stack/ { while ((getline line < blk) > 0) print line; skip=1; next }
      /^## Structure/ { skip=0 }
      !skip { print }
    ' ai-standards/PROJECT.md > "$WORK/project.new"
    cp "$WORK/project.new" ai-standards/PROJECT.md
    PROJECT_NOTE="Stack and Commands refreshed; your other sections kept"
  else
    PROJECT_NOTE="kept (no '## Stack' / '## Structure' headings found, so it was not refreshed)"
  fi
fi

# --- summary --------------------------------------------------------------------
echo
echo "Kit $KIT_VERSION installed."
echo "  AGENTS.md        index + approval policy"
echo "  ai-standards/    $(find ai-standards -name '*.md' | wc -l | tr -d ' ') rule files (loaded only when needed)"
echo "  PROJECT.md       $PROJECT_NOTE"
echo
echo "PROJECT.md reflects package.json as it is now. After installing more packages, run install.sh --refresh."
echo "Next: review ai-standards/PROJECT.md, commit, then start your AI assistant."
