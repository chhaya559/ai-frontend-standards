# Tailwind CSS

- Check `tailwind.config` (theme, colors, spacing, plugins) and use those tokens. Don't use arbitrary values (`w-[137px]`, `text-[#abc]`) when a token exists; if one is missing, ask before extending the theme (L2).
- Match the installed Tailwind version's syntax (v3 config vs v4 CSS-first).
- Compose with existing component abstractions or variant helpers (`cva`, `clsx`, `tailwind-merge`) only if the project already uses them.
- Don't use `@apply` as a general approach; extract a component instead. Follow existing practice.
- Class order: follow the project's convention (e.g. prettier-plugin-tailwindcss); don't reorder untouched lines.
- Never build class names dynamically (`text-${color}-500`); use full static strings or a lookup map so they aren't purged.
- Mobile-first: base styles first, then `sm: md: lg:` overrides. Use `dark:` only if the project supports dark mode.
- Repeated long class lists (3+ uses) → extract a component, not a CSS class.
- Include `focus-visible:` styles on interactive elements.
