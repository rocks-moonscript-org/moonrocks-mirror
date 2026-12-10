package = "freeimagetovideo-mcp"
version = "0.1.0-1"
source = {
  url = "https://gitlab.com/senthillai/freeimagetovideo-sdks/-/archive/v0.2.2/freeimagetovideo-sdks-v0.2.2.tar.gz",
  dir = "freeimagetovideo-sdks-v0.2.2/packages/freeimagetovideo-mcp-lua",
}
description = {
  summary = "Free image to video AI with no daily cap: Lua Streamable HTTP Remote MCP helper for Free Image to Video.",
  detailed = [[
Free image to video AI with no daily cap: start with no sign-up, keep going on a free account. Every video comes with sound and no watermark.
Lightweight Lua module for calling the hosted Streamable HTTP Remote MCP endpoint at https://freeimagetovideo.ai/api/mcp and MiniMax H3 video generation workflows (animate drawing, animate old photos, reference to video).
  ]],
  homepage = "https://freeimagetovideo.ai/",
  license = "MIT",
}
dependencies = {
  "lua >= 5.1",
}
build = {
  type = "builtin",
  modules = {
    ["freeimagetovideo_mcp"] = "freeimagetovideo_mcp.lua",
  },
}
