# Workflow: API integration

1. Get the contract (endpoint, method, request/response, auth, errors, pagination). Missing or conflicting → stop and ask. Never guess shapes.
2. Inspect the existing API layer: client, RTK Query slice, services, types, mocks.
3. Add the endpoint/service in that layer, following existing naming and typing (`architecture/api-rest.md`, `state/redux.md`).
4. Map the response to UI models in one place; type the boundary.
5. Wire into the UI with loading, empty, error, and retry states.
6. Cache/invalidation: use RTK Query tags or the existing mechanism; mutations invalidate affected data.
7. Test with the project's network mocking (MSW etc.) for success and error cases.
8. Verify and report; state that the live API was not tested if you couldn't.
