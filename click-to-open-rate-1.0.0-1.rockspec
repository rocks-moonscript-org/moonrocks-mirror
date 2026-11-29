package = "click-to-open-rate"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/click-to-open-rate.git",
   tag = "v1.0.0"
}
description = {
   summary = "Open rate, click rate and click-to-open rate per email campaign.",
   detailed = "Lua library and command line: from a CSV of delivered emails, opens and clicks per campaign, print open rate, click rate and click-to-open rate, best click-to-open first, plus the total. Offline, no dependencies.",
   homepage = "https://www.onegtmlab.dev/glossary/conversion-rate-optimization",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      ["click_to_open_rate"] = "click_to_open_rate/init.lua"
   },
   install = {
      bin = { ["click-to-open-rate"] = "bin/click-to-open-rate" }
   }
}
