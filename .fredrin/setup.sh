#!/usr/bin/env bash
# Fresh-checkout setup for Wind Decision (FastAPI backend + Vite/React frontend).
set -euo pipefail
cd "$(dirname "$0")/.."
[ -f .env ] || { [ -f .env.example ] && cp .env.example .env; }
# Python 3.13 (.python-version); uv fetches it if the system lacks it.
uv sync --project backend --frozen --python 3.13
npm ci --prefix frontend
echo "setup ok"
