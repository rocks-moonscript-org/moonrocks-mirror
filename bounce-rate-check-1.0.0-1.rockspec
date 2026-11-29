package = "bounce-rate-check"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/bounce-rate-check.git",
   tag = "v1.0.0"
}
description = {
   summary = "Email bounce rate and a plain ok, watch or stop verdict.",
   detailed = "Lua library and command line: bounce rate = (hard + soft) / sent, split into hard and soft rates, with ok, watch and stop verdicts at thresholds you can change (defaults 2 and 5 percent). Offline, no dependencies.",
   homepage = "https://www.onegtmlab.dev/glossary/bounce-rate",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      ["bounce_rate_check"] = "bounce_rate_check/init.lua"
   },
   install = {
      bin = { ["bounce-rate-check"] = "bin/bounce-rate-check" }
   }
}
