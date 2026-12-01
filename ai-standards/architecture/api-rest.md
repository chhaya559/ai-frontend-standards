# REST API integration

## Before coding
Need the contract: endpoint, method, request/response shape, auth, error format, pagination. If missing, conflicting, or the backend isn't ready, **ask (L2)**. Never invent fields or endpoints.

## Rules
- Use the project's existing client (RTK Query, axios instance, fetch wrapper). Don't add another HTTP library.
- Keep API calls in the services/API layer, never inline in components.
- Base URL, endpoints, and headers come from config/constants/env, not literals.
- Type request and response; validate at the boundary if the project uses a schema library. Map API shapes to UI models in one place.
- Handle: loading, success, empty, error, and cancellation/unmount; avoid race conditions (latest request wins).
- Errors: normalize via the project's error handling (`architecture/error-handling.md`); don't swallow them.
- Auth tokens attach via the existing interceptor/middleware; don't hand-add per call. Changing auth behaviour is L3.
- Retries, caching, polling, and optimistic updates only where the contract and requirements support them; with RTK Query use its mechanisms and tags.
- Never log sensitive data. Don't put secrets in client code.
