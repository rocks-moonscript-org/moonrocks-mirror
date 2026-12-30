rockspec_format = "3.0"
package = "everygen"
version = "0.1.0-1"

source = {
  url = "git+https://github.com/everygenai/everygen.git",
  tag = "v0.1.0",
}

description = {
  summary = "Official Lua SDK for EveryGen AI (everygen-ai.com) — AI video, image, and automation workflows.",
  detailed = [[
Zero-dependency Lua SDK for EveryGen AI (https://everygen-ai.com).
Provides Automation API v1 request builders, payload validation, OAuth 2.1
authorization URL builders, and async polling helpers for multi-model AI
video and image pipelines.
  ]],
  homepage = "https://everygen-ai.com",
  license = "MIT",
  issues_url = "https://github.com/everygenai/everygen/issues",
  labels = { "ai", "video", "image", "sdk", "everygen" },
}

dependencies = {
  "lua >= 5.1",
}

build = {
  type = "builtin",
  modules = {
    everygen = "lua/everygen/everygen.lua",
  },
}
