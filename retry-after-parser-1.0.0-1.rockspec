package = "retry-after-parser"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/retry-after-parser.git",
   tag = "v1.0.0"
}
description = {
   summary = "Turn Retry-After header values into wait seconds and a resume time.",
   detailed = "Lua library and command line: from a CSV of Retry-After header values (whole seconds or a fixed-form HTTP date) and the time each response was received, work out the wait in seconds, the time to resume and what is still left at a time you give, with the longest, median and p90 wait. It parses text only, sends nothing and knows no service's rules. Offline, no dependencies.",
   homepage = "https://www.onegtmlab.dev/tool-directory/sending/reply-io",
   license = "MIT"
}
dependencies = {
   "lua >= 5.3"
}
build = {
   type = "builtin",
   modules = {
      ["retry_after_parser"] = "retry_after_parser/init.lua"
   },
   install = {
      bin = { ["retry-after-parser"] = "bin/retry-after-parser" }
   }
}
