rockspec_format = "3.0"
package = "everygen-ai"
version = "0.1.0-1"

source = {
  url = "git+https://github.com/everygenai/everygen-ai.git",
  tag = "v0.1.0",
}

description = {
  summary = "Official EveryGen AI MCP connector generator and OAuth 2.1 endpoint catalog for everygen-ai.com.",
  detailed = [[
Zero-dependency Lua toolkit for EveryGen AI (https://everygen-ai.com).
Generates verified MCP client configurations for Claude Code, Cursor, Codex,
VS Code, and Cline targeting https://everygen-ai.com/mcp.
  ]],
  homepage = "https://everygen-ai.com",
  license = "MIT",
  issues_url = "https://github.com/everygenai/everygen-ai/issues",
  labels = { "ai", "mcp", "oauth", "everygen" },
}

dependencies = {
  "lua >= 5.1",
}

build = {
  type = "builtin",
  modules = {
    everygen_ai = "lua/everygen-ai/everygen_ai.lua",
  },
}
