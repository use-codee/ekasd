# Browser caching and Refresh data
Code: `frontend/src/api/queryClient.ts`, `frontend/src/hooks/useRequest.ts`, `frontend/src/components/States.tsx`.
Rules: fresh 5 min, retained 30 min, selections persist between tabs, `Refresh data` rechecks the current selection keeping results visible. Needs a browser to drive; otherwise verify via `npm run test --prefix frontend -- --run` (App.test.tsx cache tests).
