-- Challenge 1: Set up a Tiger Cloud service and create your first Hypertable
-- Service: ghw-open-source-week (klvl7sz6oa), Tiger Cloud, PostgreSQL 18.7 / TimescaleDB v2.32.2

CREATE TABLE sensor_metrics (
  time           TIMESTAMPTZ NOT NULL,
  device_id      TEXT NOT NULL,
  temperature_c  DOUBLE PRECISION,
  humidity_pct   DOUBLE PRECISION
);
-- Success (0 rows affected)

SELECT create_hypertable('sensor_metrics', 'time');
-- Success -> (1, public, sensor_metrics, t)

INSERT INTO sensor_metrics
SELECT g, 'sensor-' || i, 20 + random() * 10, 40 + random() * 20
FROM generate_series(now() - interval '6 hours', now(), interval '10 minutes') AS g,
     generate_series(1, 3) AS i;
-- Success (111 rows affected)

SELECT hypertable_name, num_chunks
FROM timescaledb_information.hypertables;
-- sensor_metrics | 1
