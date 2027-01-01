rockspec_format = "3.0"
package = "sillydev"
version = "1.7.1-1"
source = {
  -- The archive inside sillydev-1.7.1-1.src.rock.
  url = "sillydev-1.7.1.tar.gz",
  dir = "sillydev-1.7.1",
}
description = {
  summary = "Lua client for the Silly Development panel API",
  detailed = [[
Start, stop and restart your servers, send console commands, manage files, backups, schedules and
databases, and deploy from Git on Silly Development, from Lua. Includes a live console client, the
sillydev command line tool, an MCP server for AI assistants and opt-in application monitoring.]],
  homepage = "https://sillydev.co.uk/docs/panel",
  license = "MIT",
  maintainer = "Silly Development",
  labels = { "api", "sdk", "hosting" },
}
dependencies = {
  "lua >= 5.1, < 5.5",
  "luasocket >= 3.0, < 4",
  "luasec >= 1.0, < 2",
}
test_dependencies = {
  "busted >= 2.0, < 3",
  "luacheck >= 1.0, < 2",
}
test = {
  type = "busted",
}
build = {
  type = "builtin",
  modules = {
    ["sillydev"] = "src/sillydev/init.lua",
    ["sillydev.ai_setup"] = "src/sillydev/ai_setup.lua",
    ["sillydev.cli"] = "src/sillydev/cli.lua",
    ["sillydev.cli_bots"] = "src/sillydev/cli_bots.lua",
    ["sillydev.cli_server"] = "src/sillydev/cli_server.lua",
    ["sillydev.cli_websites"] = "src/sillydev/cli_websites.lua",
    ["sillydev.client"] = "src/sillydev/client.lua",
    ["sillydev.console"] = "src/sillydev/console.lua",
    ["sillydev.envelope"] = "src/sillydev/envelope.lua",
    ["sillydev.errors"] = "src/sillydev/errors.lua",
    ["sillydev.json"] = "src/sillydev/json.lua",
    ["sillydev.mcp_server"] = "src/sillydev/mcp_server.lua",
    ["sillydev.monitoring"] = "src/sillydev/monitoring.lua",
    ["sillydev.monitoring.aggregator"] = "src/sillydev/monitoring/aggregator.lua",
    ["sillydev.monitoring.client"] = "src/sillydev/monitoring/client.lua",
    ["sillydev.monitoring.runtime"] = "src/sillydev/monitoring/runtime.lua",
    ["sillydev.monitoring.serialize"] = "src/sillydev/monitoring/serialize.lua",
    ["sillydev.luvit"] = "src/sillydev/luvit.lua",
    ["sillydev.net"] = "src/sillydev/net.lua",
    ["sillydev.resources"] = "src/sillydev/resources.lua",
    ["sillydev.sha1"] = "src/sillydev/sha1.lua",
    ["sillydev.transport"] = "src/sillydev/transport.lua",
    ["sillydev.version"] = "src/sillydev/version.lua",
    ["sillydev.websocket"] = "src/sillydev/websocket.lua",
  },
  install = {
    bin = { sillydev = "bin/sillydev" },
  },
}
