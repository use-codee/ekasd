---
name: verify-app
description: Launch, health-check and drive the Wind Decision app (FastAPI backend :8000 + Vite frontend :5173) to prove a change works end to end. Use after any backend/frontend change, or when asked to run or verify the app.
---

# verify-app — Wind Decision

Stack: FastAPI (`backend/`, loads `data/processed/` into memory at startup) + Vite/React (`frontend/`, proxies `/api` to :8000). No database, no auth. Run everything from the repo root. Prereq: `bash .fredrin/setup.sh`.

Evidence dir: `/tmp/verify-app/` (logs, pids, response bodies). Created by Launch, kept by Cleanup.

## 1. Launch
Data-dir rule: the backend reads `WIND_PROCESSED_DIR` (default `data/processed`).

1. Negative check from an EMPTY data dir — startup must fail fast, not serve:
   ```sh
   mkdir -p /tmp/verify-app/empty
   WIND_PROCESSED_DIR=/tmp/verify-app/empty timeout 8 backend/.venv/bin/python -m uvicorn backend.app.main:app --port 8011 2>&1 | grep -q "Cannot load validated local data" && echo EMPTY_DIR_REFUSED_OK
   ```
2. Real launch (record pids so Cleanup kills only these):
   ```sh
   mkdir -p /tmp/verify-app
   backend/.venv/bin/python -m uvicorn backend.app.main:app --host 127.0.0.1 --port 8000 >/tmp/verify-app/be.log 2>&1 & echo $! >/tmp/verify-app/be.pid
   (cd frontend && npm run dev >/tmp/verify-app/fe.log 2>&1 & echo $! >/tmp/verify-app/fe.pid)
   ```
3. Ready means USABLE, not "port open". Poll up to 30 s until all pass:
   - `curl -sf localhost:8000/api/v1/health` → `{"status":"ok"}`
   - `curl -sf localhost:5173/api/v1/metadata` (through the Vite proxy) → JSON with `delivery_from":"2026-01-02"`
   - `curl -sf localhost:5173/` → HTML containing `<div id="root">`
   If the port is already taken (`strictPort`), another process owns it: do not kill it; report.

## 2. Doctor (read-only)
No writes, no restarts: `curl -s localhost:8000/api/v1/health`, `curl -s localhost:8000/api/v1/metadata | head -c 300`, `tail -5 /tmp/verify-app/be.log /tmp/verify-app/fe.log`, `git status --short`. Healthy = health ok, metadata has `provenance`, logs contain no `ERROR`/traceback.

## 3. Drive
API (base `http://localhost:8000/api/v1`, or `:5173/api/v1` via proxy):
- `GET /health`, `GET /metadata`
- `GET /forecasts?delivery_date=2026-01-05&cutoff_time=09:30` → 24 slots
- `GET /accuracy?delivery_from=2026-01-02&delivery_to=2026-02-01` → paired 744, mae_mw ≈ 2013.0, bias_mw ≈ +1729.9, p90 ≈ 4143.85
- Error contract: `GET /forecasts?delivery_date=2025-01-05` → 422 `{"error":{"code":"validation_error",...}}`

UI (real selectors, for a browser driver if one is available): nav `nav[aria-label="Main navigation"]` buttons `Decision` / `Accuracy` (active has `aria-current="page"`); inputs by label — `Delivery day`, `D-1 decision cutoff · UTC` (Decision); `Delivery from`, `Delivery to`, `D-1 decision cutoff · UTC` (Accuracy); button `Refresh data`; `Retry request` on error (`role=alert`); loading is `role=status`; charts are `role=img`; validation message `p.validation[role=alert]`. Dates are bounded 2026-01-02..2026-02-01 (UTC).

Component tests exercising the same UI: `npm run test --prefix frontend -- --run`.

## 4. Evidence
For each action record: the action (command/click), the resulting state (status code + key fields, or visible text), and side effects (none expected: app is read-only; confirm `git status --short` shows no tracked-file changes and logs show no ERROR). Save bodies to `/tmp/verify-app/<feature>.json`. Report numbers actually seen, never expected ones.

## 5. Cleanup
Kill only what Launch started: `kill $(cat /tmp/verify-app/be.pid) $(cat /tmp/verify-app/fe.pid)` (the Vite `npm` wrapper leaves a node child: also `pkill -f "$PWD/frontend/node_modules/.bin/vite"`). Never `pkill node`/`pkill python`. Keep `/tmp/verify-app/` evidence. Confirm ports 8000/5173 free.

## Feature map
One file per user-facing feature in `features/`:
- `features/decision-view.md` — forecast selection at a cutoff
- `features/accuracy-view.md` — accuracy metrics over a range
- `features/input-validation.md` — bounds and error states
- `features/data-integrity.md` — startup validation and metadata/provenance
- `features/browser-caching.md` — query cache and Refresh data
