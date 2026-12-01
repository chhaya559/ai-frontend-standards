# Redux (Redux Toolkit only)

Redux is the only global state library. Never suggest or add Zustand, MobX, Recoil, Jotai, etc. For component-local state use React state.

## Before changing state
Inspect existing slices, selectors, thunks, and RTK Query APIs. Extend them; don't create parallel ones. Follow the project's file layout (feature slices vs `store/` folder).

## Rules
- Use Redux Toolkit (`configureStore`, `createSlice`, `createAsyncThunk`, `createEntityAdapter`). Legacy hand-written Redux in an existing area: match it, don't mix styles, and ask before migrating (L2).
- Server data: use RTK Query if the project has it (define endpoints in the existing API slice; use tags for invalidation). Don't duplicate server data into slices.
- Put only shared/cross-component state in Redux; keep UI-only state (modal open, input text) local.
- Store serializable data only. No functions, class instances, Promises, or Dates (use ISO strings/timestamps).
- Keep state normalized and minimal; derive the rest with selectors.
- Access state through selectors (`createSelector` for derived/expensive); components don't reach into state shape.
- Use typed hooks (`useAppSelector`, `useAppDispatch`) if the project defines them.
- Reducers: pure, no side effects; side effects go in thunks/listener middleware/RTK Query.
- Thunks: handle `pending/fulfilled/rejected`; surface errors via `rejectWithValue` or the project's pattern.
- Select narrowly to avoid rerenders; don't select the whole slice.
- Persisted state (redux-persist etc.): changing shape needs a migration (L2).
