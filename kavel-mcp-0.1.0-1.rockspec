package = "kavel-mcp"
version = "0.1.0-1"
source = {
  url = "https://gitlab.com/rublock70/kavel-sdks/-/archive/v0.1.0/kavel-sdks-v0.1.0.tar.gz",
  dir = "kavel-sdks-v0.1.0"
}
description = {
  summary = "Lua MCP JSON-RPC helper for Kavel AI video and image tools.",
  detailed = "Kavel is a free AI video generator and AI image generator — 4K clips with sound, and images you can run without an account or a card.",
  homepage = "https://www.kavel.ai/",
  license = "MIT"
}
dependencies = {
  "lua >= 5.1"
}
build = {
  type = "builtin",
  modules = {
    ["kavel_mcp"] = "lua-mcp/kavel_mcp.lua"
  }
}
