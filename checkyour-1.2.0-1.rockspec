package = "checkyour"
version = "1.2.0-1"

source = {
   url = "git+https://github.com/sieep-coding/Check-Your-Lua.git",
   tag = "v1.2.0"
}

description = {
   summary = "A minimal Lua Testing Framework",
   detailed = [[
      Check Your Lua is a single-file testing framework
      with zero dependencies. It supports describe/it blocks,
      parameterized theory tests, lifecycle hooks, and assertions.
   ]],
   homepage = "https://github.com/sieep-coding/Check-Your-Lua",
   license = "MIT"
}

dependencies = {
   "lua >= 5.1"
}

build = {
   type = "builtin",
   modules = {
      checkyour = "checkyour.lua"
   }
}
