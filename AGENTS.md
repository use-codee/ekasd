# Conventions
- Stack: Python 3.13 + FastAPI + uv (`backend/`), Node 24 / npm 11 + Vite + React 19 + TypeScript + vitest (`frontend/`). Versions pinned in `.python-version`, `.node-version`; dependencies pinned exactly, lockfiles committed.
- Setup: `bash .fredrin/setup.sh`. Run: uvicorn on :8000, `npm run dev --prefix frontend` on :5173 (proxies `/api`). Docker: `docker compose up --build` → :8080.
- Checks (same as `.github/workflows/ci.yml`), from repo root:
  `backend/.venv/bin/ruff check backend scripts`; `backend/.venv/bin/ruff format --check backend scripts`; `backend/.venv/bin/python -m pytest backend/tests`; `npm run lint|test -- --run|build --prefix frontend`.
- Backend imports use the `backend.app...` absolute path and run from the repo root; API under `/api/v1`; errors use `{"error":{"code","message","details"}}`.
- Config via `WIND_*` env vars / root `.env` (see `.env.example`); never commit `.env`. `/docs/` is git-ignored.
- Data is read-only at runtime; do not download from Elexon in request paths.
- Verify a change with the `verify-app` skill (`.claude/skills/verify-app/`).
