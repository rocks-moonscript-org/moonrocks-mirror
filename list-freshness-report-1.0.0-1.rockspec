package = "list-freshness-report"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/list-freshness-report.git",
   tag = "v1.0.0"
}
description = {
   summary = "Report how fresh a contact or account list is: fresh, stale or never verified.",
   detailed = "Lua library and command line: from a CSV of records with a source and a last verified date, count how many are fresh, stale or never verified against a maximum age that you set, per source, and list the oldest verified records. Today is always an input, the clock is never read. Offline, no dependencies.",
   homepage = "https://www.onegtmlab.dev/tool-directory/data-platforms",
   license = "MIT"
}
dependencies = {
   "lua >= 5.3"
}
build = {
   type = "builtin",
   modules = {
      ["list_freshness_report"] = "list_freshness_report/init.lua"
   },
   install = {
      bin = { ["list-freshness-report"] = "bin/list-freshness-report" }
   }
}
