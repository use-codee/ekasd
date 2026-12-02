# Wind Decision — vocabulary
- **Decision time / cutoff**: assumed 09:30 UTC on D-1; not a verified market gate closure.
- **Delivery day/hour**: UTC hour being purchased; range 2026-01-02..2026-02-01.
- **WINDFOR**: Elexon wind forecasts; timestamp T = interval [T, T+1h). **FUELHH**: half-hourly actuals, filtered to WIND; hourly actual = mean of two half-hours, both required.
- **Error** = forecast − actual (positive bias = over-forecast). Metrics: MAE, bias, P90 abs error, RMSE, MAPE (zero actuals excluded from MAPE only).
- **Processed data**: `data/processed/*.csv` + checksum `manifest.json`, loaded once at backend startup; ingestion is a separate script.
