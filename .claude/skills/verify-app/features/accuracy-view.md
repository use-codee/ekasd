# Accuracy view
Code: `frontend/src/pages/AccuracyPage.tsx`, `backend/app/api/v1/accuracy.py`.
Drive: `GET /api/v1/accuracy?delivery_from=2026-01-02&delivery_to=2026-02-01`. Expect coverage paired 744, mae_mw ≈ 2013.0, bias_mw ≈ +1729.9, p90_absolute_error_mw ≈ 4143.85, plus horizon/hour/day breakdowns.
UI: Accuracy tab, metric strip `aria-label="Primary accuracy metrics"`, breakdown tables.
