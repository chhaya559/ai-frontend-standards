# Frontend security

- Never commit or hardcode secrets, API keys, or tokens. Never read or modify `.env*`/secrets without permission (L3). Remember: any `VITE_`/`NEXT_PUBLIC_`/`REACT_APP_` var is public.
- Don't use `dangerouslySetInnerHTML`, `innerHTML`, or `eval`. If unavoidable, sanitize with a vetted library (e.g. DOMPurify) and ask first.
- Treat all external data (API, URL params, storage, postMessage) as untrusted; validate/encode before use.
- Don't build URLs or queries from raw user input; encode params. Validate redirect targets.
- Tokens: prefer httpOnly cookies per the backend's design; avoid localStorage for long-lived sensitive tokens (web); use secure storage in React Native (Keychain/Keystore). Don't change auth storage without permission (L3).
- Don't log or display sensitive data (tokens, PII, passwords).
- External links: `rel="noopener noreferrer"` with `target="_blank"`.
- Client-side role checks are UX only; authorization is enforced by the server. Changing guards/permissions is L3.
- Adding a dependency: check it's maintained and necessary (L2). Don't run `npm audit fix --force` without asking.
