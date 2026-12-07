-- Challenge 3: Accelerate Dashboards with Continuous Aggregates
-- Hourly rollups of the iot_readings hypertable, with an automatic refresh policy.

CREATE MATERIALIZED VIEW iot_readings_hourly
WITH (timescaledb.continuous) AS
SELECT time_bucket(interval '1 hour', time) AS hour,
       device_id,
       avg(value) AS avg_value,
       min(value) AS min_value,
       max(value) AS max_value
FROM iot_readings
GROUP BY hour, device_id;
-- Success (0 rows affected)

-- Dashboard-style query reads the continuous aggregate instead of raw rows
SELECT hour, device_id, avg_value, min_value, max_value
FROM iot_readings_hourly
ORDER BY hour DESC, device_id
LIMIT 10;
-- Success (10 rows), e.g. 2026-12-07 08:00:00+00 | dev-1 | 26.918... | 26.918... | 26.918...

-- Keep the aggregate fresh
SELECT add_continuous_aggregate_policy('iot_readings_hourly',
  start_offset      => interval '6 hours',
  end_offset        => interval '1 hour',
  schedule_interval => interval '1 hour');
-- Success (1 row) -> background job id 1001

SELECT job_id, application_name, schedule_interval
FROM timescaledb_information.jobs
WHERE application_name LIKE '%continuous%';
