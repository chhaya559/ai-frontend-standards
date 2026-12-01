# Responsive design

- Mobile-first; use the project's existing breakpoints (tokens/config), don't invent new ones.
- Fluid layouts (flex/grid, `%`, `fr`, `minmax`, `clamp`) before fixed widths. Avoid fixed heights on content.
- Use `rem`-based type; text must remain readable when the user scales fonts (up to 200%).
- Verify at the narrowest (~320px) and widest supported widths; no horizontal scroll or clipped content.
- Touch targets at least 44x44px; adequate spacing between them.
- Images/media: `max-width: 100%`, set aspect ratio/dimensions to avoid layout shift; use `srcset`/`picture` where the project does.
- Prefer container queries only if the project's browser support and stack already allow it.
- Don't hide critical content or actions on small screens; reorganize instead.
- React Native: use flex and `useWindowDimensions`; handle orientation and safe areas.
- If you can't view the result, state that responsive behaviour was not visually verified.
