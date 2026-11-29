package = "lead-round-robin"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/lead-round-robin.git",
   tag = "v1.0.0"
}
description = {
   summary = "Weighted round-robin lead assignment with caps.",
   detailed = "Lua library and command line: hand leads to reps in turn, with a weight per rep (Ana:2 gets twice the leads of Ben:1) and an optional cap; smooth weighted round-robin, so the turns are spread out, and the result is the same every run. Offline, no dependencies.",
   homepage = "https://www.onegtmlab.dev/glossary/sales-lead",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      ["lead_round_robin"] = "lead_round_robin/init.lua"
   },
   install = {
      bin = { ["lead-round-robin"] = "bin/lead-round-robin" }
   }
}
