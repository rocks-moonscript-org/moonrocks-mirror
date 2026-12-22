package = "checkyour"
version = "1.3.0-1"

source = {
   url = "git+https://github.com/sieep-coding/Check-Your-Lua.git",
   tag = "v1.3.0"
}

description = {
   summary = "A minimal Lua Testing Framework",
   detailed = [[
      Check Your Lua is a single-file testing framework
      with zero dependencies. It supports focused/skipped tests,
      suite and per-test hooks, parameterized tests, assertions,
      seeded execution, listing, and JSON reporting.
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
