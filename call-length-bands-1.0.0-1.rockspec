package = "call-length-bands"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/call-length-bands.git",
   tag = "v1.0.0"
}
description = {
   summary = "Sort call lengths into bands and summarise them per rep.",
   detailed = "Lua library and command line: from a CSV of calls with a rep and a length in seconds, count calls per length band (edges set by you), and show total talk time, median, p90, the longest call and a per rep summary. It measures call length only, not outcomes or quality. Offline, no dependencies.",
   homepage = "https://www.onegtmlab.dev/tool-directory/sourcing/cognism",
   license = "MIT"
}
dependencies = {
   "lua >= 5.3"
}
build = {
   type = "builtin",
   modules = {
      ["call_length_bands"] = "call_length_bands/init.lua"
   },
   install = {
      bin = { ["call-length-bands"] = "bin/call-length-bands" }
   }
}
