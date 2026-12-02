# Data integrity and provenance
Code: `backend/app/data/repository.py`, `data/processed/manifest.json`.
Drive: `GET /api/v1/metadata` → `provenance.inputs` checksums match `sha256sum data/processed/*.csv`. Empty/corrupt `WIND_PROCESSED_DIR` → startup fails with `Cannot load validated local data` (see Launch step 1). Tests: `backend/.venv/bin/python -m pytest backend/tests/test_repository.py`.
