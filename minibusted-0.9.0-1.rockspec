rockspec_format = "3.0"
package = "minibusted"
version = "0.9.0-1"
source = {
   url = "git+https://github.com/Deltachaos/minibusted.git",
   tag = "0.9.0"
}
description = {
   summary = "Minimal busted-compatible Lua test runner",
   detailed = [[
Loads busted-style describe/it specs, runs them with luassert, and
selects tests through a small fluent API. No Moonscript, no busted
output handlers.
]],
   homepage = "https://github.com/Deltachaos/minibusted",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1",
   "luassert"
}
build = {
   type = "builtin",
   modules = {
      minibusted = "src/minibusted.lua"
   }
}
test = {
   type = "command",
   script = "spec/run.lua"
}
