package = "rate-limit-window-check"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/rate-limit-window-check.git",
   tag = "v1.0.0"
}
description = {
   summary = "Count requests per sliding window per endpoint from a request log you give it.",
   detailed = "Lua library and command line: from a CSV of request times, endpoints and HTTP statuses, count the requests in a sliding window per endpoint, report the peak, the requests above a limit you set and the 429 responses. It reads your log lines only, sends nothing and knows no service's real limit. Offline, no dependencies.",
   homepage = "https://www.onegtmlab.dev/tool-directory/sending/smartlead",
   license = "MIT"
}
dependencies = {
   "lua >= 5.3"
}
build = {
   type = "builtin",
   modules = {
      ["rate_limit_window_check"] = "rate_limit_window_check/init.lua"
   },
   install = {
      bin = { ["rate-limit-window-check"] = "bin/rate-limit-window-check" }
   }
}
