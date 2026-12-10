package = "movoa-mcp"
version = "0.1.0-1"
source = {
   url = "git+https://gitlab.com/sweaterswo/movoa-sdks.git",
   tag = "v0.1.1"
}
description = {
   summary = "Lua MCP JSON-RPC and embed helper for Movoa AI video generator with sound",
   detailed = [[
Unlimited AI video generator with sound: on paid plans the tenth take of a shot costs what the first did, and your first clip is free to make right now.
Zero-dependency Lua helper for Movoa (https://movoa.ai/) Streamable HTTP MCP (https://movoa.ai/api/mcp) and zero-signup embeddable widgets (https://movoa.ai/embed/text-to-video).
Create an API key at https://movoa.ai/settings/apikeys or view live plans at https://movoa.ai/pricing.
]],
   homepage = "https://movoa.ai/?utm_source=luarocks&utm_medium=movoa-mcp",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      movoa_mcp = "packages/movoa-mcp-lua/movoa_mcp.lua"
   }
}
