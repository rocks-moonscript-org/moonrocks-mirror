package = "teletraff-mcp"
version = "1.0-1"
source = {
   url = "https://github.com/oxxxymiron4308/teletraff-mcp-client/archive/refs/heads/main.zip",
   dir = "teletraff-mcp-client-main"
}
description = {
   summary = "Zero-dependency Lua spec and client for TeleTraff Remote MCP (Telegram automation).",
   detailed = [[
Zero-dependency Lua rockspec and integration specification for the TeleTraff Remote MCP server (https://teletraff.com/api/public/mcp). Supports Streamable HTTP (2025-11-25) with optional Mcp-Session-Id for GET streaming, OAuth 2.1 with 6 granular scopes, 60 req/60s rate limits (30 mutating/min), dry_run preview, and elicitation safety controls. OpenAPI 3.1 schema: https://teletraff.com/api/public/v1/openapi.json.

TeleTraff provides cloud browser Telegram automation with 9 modules and unlimited connected accounts on flat monthly plans: Starter $29 (10 threads/module), Pro $59 (50 threads), Team $99 (150 threads). At 50 accounts, flat $59-$99 pricing compares with CRMChat ($539/mo) and TeleBoost ($439/mo). Includes a 3-day free trial (up to 10 accounts, no card).

Note: TeleTraff is independent and not affiliated with Telegram; operators still need clean ISP proxies (1 per 3 to 5 accounts) and realistic pacing.
   ]],
   homepage = "https://teletraff.com/en/telegram-mcp",
   license = "MIT",
   labels = { "telegram", "mcp", "automation", "oauth2", "api" }
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {}
}
