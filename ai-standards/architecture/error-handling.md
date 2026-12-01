# Error handling

- Follow the project's existing error pattern (error boundary, toast/notification system, error utils). Don't invent a parallel one.
- Handle errors where there's something useful to do: show a message, retry, fall back. Don't catch just to re-throw or silence.
- No empty `catch`. Never swallow errors; at minimum surface or report them via the project's logger/monitoring.
- User-facing messages: plain language, actionable, no stack traces or internals. Message text comes from the project's strings source (see `AGENTS.md`); never hardcode it.
- Distinguish error types where behaviour differs (network, 401/403, 404, validation 4xx, 5xx).
- Async UI always has an error state with a retry path where sensible.
- React: error boundaries around route/feature areas (web); handle global JS errors per project in React Native.
- Type caught errors as `unknown` and narrow before use.
- Never expose sensitive data in messages or logs.
- Changing how 401/403 are handled is an auth change (L3).
