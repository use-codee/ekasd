# Decision view
Code: `frontend/src/pages/DecisionPage.tsx`, `backend/app/api/v1/forecasts.py`, `backend/app/services/analytics.py` (`select_day`).
Drive: `GET /api/v1/forecasts?delivery_date=2026-01-05&cutoff_time=09:30`. Expect `decision_date` 2026-01-04, `cutoff_utc` 2026-01-04T09:30:00Z, 24 `slots`, each `publish_time` <= cutoff, `coverage.missing_forecasts` 0.
Also vary `cutoff_time` (e.g. 00:00): slots' publish_time must stay <= new cutoff (no future leakage).
UI: Decision tab, `Delivery day` + cutoff inputs, hourly table + chart.
