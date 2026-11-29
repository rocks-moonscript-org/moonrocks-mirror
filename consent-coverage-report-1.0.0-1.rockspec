package = "consent-coverage-report"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/consent-coverage-report.git",
   tag = "v1.0.0"
}
description = {
   summary = "Count consent yes, no and unknown in a contact list, in total and per source.",
   detailed = "Lua library and command line: from a CSV of contact_id, source and consent, report the counts and shares of consent yes, no and unknown, a per source breakdown, and the sources with no recorded consent. It counts what your file says and gives no legal advice. Offline, no dependencies.",
   homepage = "https://www.onegtmlab.dev/glossary/first-party-data",
   license = "MIT"
}
dependencies = {
   "lua >= 5.3"
}
build = {
   type = "builtin",
   modules = {
      ["consent_coverage_report"] = "consent_coverage_report/init.lua"
   },
   install = {
      bin = { ["consent-coverage-report"] = "bin/consent-coverage-report" }
   }
}
