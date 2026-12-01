BEGIN;

SELECT pg_advisory_xact_lock(208175341);
CREATE EXTENSION IF NOT EXISTS timescaledb;

CREATE TABLE IF NOT EXISTS public.telemetry_readings (
  received_at TIMESTAMPTZ NOT NULL,
  device_id TEXT NOT NULL,
  data_type_id TEXT NOT NULL,
  data JSONB NOT NULL
);

SELECT create_hypertable(
  'public.telemetry_readings',
  by_range('received_at'),
  create_default_indexes => FALSE,
  if_not_exists => TRUE
);

CREATE INDEX IF NOT EXISTS telemetry_readings_device_type_time_idx
  ON public.telemetry_readings (device_id, data_type_id, received_at DESC);

COMMIT;
