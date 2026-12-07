#!/usr/bin/env python3
"""Real-time financial data pipeline for Tiger Cloud (MLH GHW: Open Source Week).

Creates the `trades` hypertable and keeps appending real-time ticks to the Tiger Cloud
service ghw-open-source-week (project dffn0cr5tj). Replace make_tick() with a real
market-data feed (websocket / Kafka / exchange REST poller) to go from simulated to live data.

    pip install psycopg2-binary
    DATABASE_URL="postgres://tsdbadmin@...:36652/tsdb?sslmode=require" python3 ingest_real_time_financial_data.py
"""
import os
import random
import time
from datetime import datetime, timezone

import psycopg2
from psycopg2.extras import execute_values

DATABASE_URL = os.environ["DATABASE_URL"]
SYMBOLS = ("AAPL", "TSLA")
INTERVAL_SECONDS = 2

SETUP_SQL = """
CREATE TABLE IF NOT EXISTS trades (
  time   TIMESTAMPTZ NOT NULL,
  symbol TEXT NOT NULL,
  price  NUMERIC(10,2),
  volume INTEGER
);
SELECT create_hypertable('trades', 'time', if_not_exists => TRUE);
"""


def make_tick(symbol):
    """Simulated market tick; swap for a real feed message."""
    return (datetime.now(timezone.utc), symbol,
            round(100 + random.random() * 50, 2), random.randint(1, 1000))


def main():
    conn = psycopg2.connect(DATABASE_URL)
    conn.autocommit = True
    with conn.cursor() as cur:
        cur.execute(SETUP_SQL)
        while True:
            ticks = [make_tick(s) for s in SYMBOLS]
            execute_values(
                cur,
                "INSERT INTO trades (time, symbol, price, volume) VALUES %s",
                ticks,
            )
            print("ingested", ticks)
            time.sleep(INTERVAL_SECONDS)


if __name__ == "__main__":
    main()
