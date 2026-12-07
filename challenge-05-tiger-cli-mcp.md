# Challenge 5 — Integrate Tiger Cloud with your AI Agent (Tiger CLI + MCP)

Tiger Cloud ships the **Tiger CLI** with a built-in **MCP (Model Context Protocol) server**, so an
AI agent such as Claude Code, Cursor or Windsurf can query and explore the `ghw-open-source-week`
service directly.

Console dashboard (project `dffn0cr5tj` → **CLI / MCP** tab):
- Tiger CLI: https://console.cloud.tigerdata.com/projects/dffn0cr5tj/cli-mcp/cli
- Tiger MCP: https://console.cloud.tigerdata.com/projects/dffn0cr5tj/cli-mcp/mcp

Screenshots of that dashboard are attached on the MLH challenge page (they show the service's
CLI/MCP setup for this project).

## Steps shown by the Tiger Cloud console

1. Install the Tiger CLI (Linux / Debian shown):
   ```bash
   curl -s https://packagecloud.io/install/repositories/timescale/tiger-cli/script.deb.sh | sudo os=any dist=any bash
   sudo apt-get install tiger-cli
   ```
   (also offered: MacOS, Windows, Red Hat/Fedora, install script, Homebrew, Go)
2. Log in and connect the CLI to the Tiger account:
   ```bash
   tiger auth login
   ```
3. Verify the connection / list services:
   ```bash
   tiger service list
   ```
4. Connect the AI tool through the MCP server:
   ```bash
   tiger mcp install
   ```
   Tiger CLI includes: MCP server for AI tool integration, terminal commands to manage services,
   and database connection & query tools (`tiger db connect`, `tiger service logs`).
5. Ask the agent, e.g. in Claude Code:
   - "What tables do I have in my database?"
   - "Show me the schema for the users table"

Against this project's service the agent's first question returns the tables created for the
earlier challenges: `sensor_metrics`, `iot_devices`, `iot_readings`, `iot_readings_hourly`
(continuous aggregate) and `trades`.

## Docs referenced by the console
- Tiger CLI documentation: https://www.tigerdata.com/docs/get-started/quickstart/tiger-cli
- Tiger CLI cookbook: https://github.com/timescale/pg-ai-cookbook
- MCP setup guide: https://www.tigerdata.com/docs/ai/latest/mcp-server
- Tiger CLI source: https://github.com/timescale/tiger-cli
