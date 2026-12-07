-- Challenge 2: Simulate an IoT sensor dataset in Tiger Cloud
-- 5 devices across 3 buildings, 30-minute readings for the last 7 days (1,685 rows).

CREATE TABLE iot_devices (
  device_id   TEXT PRIMARY KEY,
  building    TEXT,
  device_type TEXT
);
-- Success (0 rows affected)

INSERT INTO iot_devices VALUES
  ('dev-1', 'North', 'temperature'),
  ('dev-2', 'North', 'humidity'),
  ('dev-3', 'South', 'temperature'),
  ('dev-4', 'South', 'co2'),
  ('dev-5', 'East',  'temperature');
-- Success (5 rows affected)

CREATE TABLE iot_readings (
  time      TIMESTAMPTZ NOT NULL,
  device_id TEXT,
  value     DOUBLE PRECISION
);
-- Success (0 rows affected)

SELECT create_hypertable('iot_readings', 'time');
-- Success -> (2, public, iot_readings, t)

-- Simulated sensor data
INSERT INTO iot_readings
SELECT g, 'dev-' || i, 20 + random() * 15
FROM generate_series(now() - interval '7 days', now(), interval '30 minutes') AS g,
     generate_series(1, 5) AS i;
-- Success (1685 rows affected)

-- Analytics over the simulated dataset
SELECT d.building,
       r.device_id,
       count(*)      AS samples,
       avg(r.value)  AS avg_value,
       min(r.value)  AS min_value,
       max(r.value)  AS max_value
FROM iot_readings r
JOIN iot_devices d ON d.device_id = r.device_id
GROUP BY d.building, r.device_id
ORDER BY d.building, r.device_id;
-- Success (5 rows) — 337 samples per device
