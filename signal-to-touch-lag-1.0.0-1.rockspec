package = "signal-to-touch-lag"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/signal-to-touch-lag.git",
   tag = "v1.0.0"
}
description = {
   summary = "Measure the days between a buying signal and your first touch of the account.",
   detailed = "Lua library and command line: from a CSV of accounts with the date a signal was seen and the date of your first touch, report median, p90 and longest lag, the share touched within a window that you set, fixed lag bands, and the accounts not yet touched. It reads no clock and sends nothing. Offline, no dependencies.",
   homepage = "https://www.onegtmlab.dev/blog/intent-based-linkedin-outreach-the-workflow-for-2026",
   license = "MIT"
}
dependencies = {
   "lua >= 5.3"
}
build = {
   type = "builtin",
   modules = {
      ["signal_to_touch_lag"] = "signal_to_touch_lag/init.lua"
   },
   install = {
      bin = { ["signal-to-touch-lag"] = "bin/signal-to-touch-lag" }
   }
}
