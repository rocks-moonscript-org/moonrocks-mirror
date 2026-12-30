package = "gikyapi"
version = "1.0.0-1"
source = {
  url = "git+https://github.com/ningmeng8517-spec/gikyapi-lua.git",
  tag = "v1.0.0"
}
description = {
  summary = "Official Lua client for Giky API (https://gikyapi.com/)",
  detailed = "Lightweight Lua client helper for Giky API — unified AI image, video, and music generation API across 54 live models.",
  homepage = "https://gikyapi.com/",
  license = "MIT"
}
dependencies = { "lua >= 5.1" }
build = {
  type = "builtin",
  modules = {
    gikyapi = "src/gikyapi.lua"
  }
}
