package = "list-net-growth"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/list-net-growth.git",
   tag = "v1.0.0"
}
description = {
   summary = "Month by month email list size, net growth and churn.",
   detailed = "Lua library and command line: from a CSV of new subscribers, unsubscribes and bounces per month and a starting list size, print opening size, losses, net change, closing size, growth rate and churn rate per month, plus the totals. Offline, no dependencies.",
   homepage = "https://www.onegtmlab.dev/glossary/lead-magnet",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      ["list_net_growth"] = "list_net_growth/init.lua"
   },
   install = {
      bin = { ["list-net-growth"] = "bin/list-net-growth" }
   }
}
