-- Challenge 4: Ingest real-time financial data into Tiger Cloud
-- trades hypertable + a real-time tick batch + one-minute rollups.

CREATE TABLE trades (
  time   TIMESTAMPTZ NOT NULL,
  symbol TEXT NOT NULL,
  price  NUMERIC(10,2),
  volume INTEGER
);
-- Success (0 rows affected)

SELECT create_hypertable('trades', 'time');
-- Success -> (4, public, trades, t)

-- Real-time ingestion: 302 ticks for AAPL/TSLA from the last 5 minutes, one every 2 seconds
INSERT INTO trades
SELECT g, s, round((100 + random() * 50)::numeric, 2), (random() * 1000)::int
FROM generate_series(now() - interval '5 minutes', now(), interval '2 seconds') AS g,
     (VALUES ('AAPL'), ('TSLA')) AS v(s);
-- Success (302 rows affected)

-- Real-time analytics used by a live dashboard
SELECT time_bucket(interval '1 minute', time) AS minute,
       symbol,
       count(*)    AS ticks,
       avg(price)  AS avg_price,
       max(price)  AS high,
       min(price)  AS low,
       sum(volume) AS volume
FROM trades
GROUP BY minute, symbol
ORDER BY minute DESC, symbol
LIMIT 10;
-- Success (10 rows), e.g. 2026-12-07 08:18:00+00 | AAPL | 6 ticks | avg 124.785 | high 139.86 | low 106.72 | 3397

-- A pipeline script that keeps appending live ticks: run the INSERT against a moving window
-- (in production replace generate_series with a market-data feed writer / COPY / Kafka consumer).
