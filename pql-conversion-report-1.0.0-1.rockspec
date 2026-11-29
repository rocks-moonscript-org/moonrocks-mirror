package = "pql-conversion-report"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/pql-conversion-report.git",
   tag = "v1.0.0"
}
description = {
   summary = "Signup to PQL to paid conversion by source.",
   detailed = "Lua library and command line: from a CSV of signups, product-qualified leads and paid accounts per source, print signup to PQL, PQL to paid and signup to paid rates, best source first, plus the total. Offline, no dependencies.",
   homepage = "https://www.onegtmlab.dev/glossary/product-led-growth",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      ["pql_conversion_report"] = "pql_conversion_report/init.lua"
   },
   install = {
      bin = { ["pql-conversion-report"] = "bin/pql-conversion-report" }
   }
}
