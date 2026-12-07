# Tiger Cloud - MLH Global Hack Week: Open Source Week

Proof of the Tiger Cloud (Timescale) challenges completed during MLH Global Hack Week: Open Source Week. All work was done on a free Shared Free Tiger Cloud service (no credit card, no payment).

## Tiger Cloud setup

- Account: tangqianji047@gmail.com (signed up with Google at https://www.tigerdata.com/go/trial)
- Project ID: dffn0cr5tj
- Service name: ghw-open-source-week (Service ID klvl7sz6oa)
- Plan: Shared Free, 0 USD/hr, 1 GiB, always zero cost
- Cloud / Region: AWS us-east-1 (N. Virginia)
- PostgreSQL / TimescaleDB: 18.7 / v2.32.2 (latest)
- Connection string: postgres://tsdbadmin@klvl7sz6oa.dffn0cr5tj.tsdb.cloud.timescale.com:36652/tsdb?sslmode=require
- Service overview: https://console.cloud.tigerdata.com/projects/dffn0cr5tj/services/klvl7sz6oa/overview
- Tiger CLI: https://console.cloud.tigerdata.com/projects/dffn0cr5tj/cli-mcp/cli
- Tiger MCP: https://console.cloud.tigerdata.com/projects/dffn0cr5tj/cli-mcp/mcp

Every statement below was run in the Tiger Cloud console SQL Editor and returned Success (screenshots of the console are attached on the MLH challenge pages).

## Challenges

1. Set up a Tiger Cloud service and create your first Hypertable - challenge-01-first-hypertable.sql: creates sensor_metrics, converts it with create_hypertable() returning (1, public, sensor_metrics, t), loads 111 rows, confirms it in timescaledb_information.hypertables.
2. Simulate an IoT sensor dataset - challenge-02-iot-sensor-dataset.sql: device dimension table plus the iot_readings hypertable, 1685 generated readings over 7 days and per-building analytics (337 samples per device).
3. Accelerate Dashboards with Continuous Aggregates - challenge-03-continuous-aggregates.sql: iot_readings_hourly continuous aggregate using time_bucket(), an auto-refresh policy (job id 1001) and dashboard queries against the materialized view.
4. Ingest real-time financial data - challenge-04-real-time-financial-data.sql: trades hypertable, a real-time batch of 302 AAPL/TSLA ticks and one-minute rollups.
5. Integrate Tiger Cloud with your AI Agent with the Tiger CLI and MCP - challenge-05-tiger-cli-mcp.md: Tiger CLI and Tiger MCP setup from the console CLI / MCP dashboard (tiger auth login, tiger service list, tiger mcp install) for Claude Code, Cursor or Windsurf.














