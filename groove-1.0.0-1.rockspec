package = "groove"
version = "1.0.0-1"
source = {
  url = "git+https://github.com/mixbeatly/lua-groove.git",
  tag = "v1.0.0"
}
description = {
  summary = "Step patterns, swing and tempo maths for drum machines and games",
  detailed = [[
Write a drum pattern as text, get the start time of every hit in seconds.
Includes swing, Euclidean rhythms, pattern rotation and tap tempo.
One file, no dependencies, works with Lua 5.1 to 5.4, LuaJIT and LOVE.
]],
  homepage = "https://mixbeatly.com/beat-maker/",
  license = "MIT"
}
dependencies = {
  "lua >= 5.1"
}
build = {
  type = "builtin",
  modules = {
    groove = "groove.lua"
  }
}
