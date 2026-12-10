rockspec_format = "3.0"
package = "movoa-video"
version = "0.1.0-1"
source = {
  url = "git+https://gitlab.com/sweaterswo/movoa-sdks.git",
  tag = "v0.1.5",
  dir = "movoa-sdks/packages/movoa-video-lua"
}
description = {
  summary = "Unlimited AI video generator with sound: on paid plans the tenth take of a shot costs what the first did, and your first clip is free to make right now.",
  detailed = [[
Unlimited AI video generator with sound: on paid plans the tenth take of a shot costs what the first did, and your first clip is free to make right now.

Lightweight Lua client helpers for Movoa AI shorts generator and synchronized-audio video workflows (MiniMax H3, Seedance 2.5, Veo 3.1 Fast, Grok Imagine).
Start free with no sign-up at https://movoa.ai/video/ai-shorts-generator or review plans at https://movoa.ai/pricing.
  ]],
  homepage = "https://movoa.ai/video/ai-shorts-generator",
  license = "MIT",
  labels = { "ai-video", "ai-shorts-generator", "video-generation", "minimax", "movoa" }
}
dependencies = {
  "lua >= 5.1"
}
build = {
  type = "builtin",
  modules = {
    ["movoa.video"] = "src/movoa/video.lua"
  }
}
