package = "email-verification-summary"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/email-verification-summary.git",
   tag = "v1.0.0"
}
description = {
   summary = "Summarise an email verifier's result file.",
   detailed = "Lua library and command line: from a CSV of email and verifier status, print the count and share per status (valid, catch-all, risky, unknown, disposable, invalid) and how many addresses are safe to send to, with or without catch-all. Offline, no dependencies.",
   homepage = "https://www.onegtmlab.dev/glossary/email-verification",
   license = "MIT"
}
dependencies = {
   "lua >= 5.1"
}
build = {
   type = "builtin",
   modules = {
      ["email_verification_summary"] = "email_verification_summary/init.lua"
   },
   install = {
      bin = { ["email-verification-summary"] = "bin/email-verification-summary" }
   }
}
