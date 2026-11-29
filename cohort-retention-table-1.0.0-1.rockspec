package = "cohort-retention-table"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/cohort-retention-table.git",
   tag = "v1.0.0"
}
description = {
   summary = "Customer retention table by signup-month cohort.",
   detailed = "Lua library and command line: from a customers CSV (signup month, last active month) print the share of each signup cohort still active in month 0, 1, 2 and so on. Offline, no dependencies.",
   homepage = "https://www.onegtmlab.dev/glossary/customer-lifetime-value",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      ["cohort_retention_table"] = "cohort_retention_table/init.lua"
   },
   install = {
      bin = { ["cohort-retention-table"] = "bin/cohort-retention-table" }
   }
}
