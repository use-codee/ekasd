# Input validation and error states
Drive: `delivery_date=2025-01-05` or reversed ranges → 422 with `error.code=validation_error`; malformed `cutoff_time` (e.g. `25:99`) → 422.
UI: out-of-range date or bad time shows `p.validation[role=alert]`; failed requests show `Retry request`.
