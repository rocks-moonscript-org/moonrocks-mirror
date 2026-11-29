package = "content-gap-finder"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/content-gap-finder.git",
   tag = "v1.0.0"
}
description = {
   summary = "Find gaps and empty weeks in a content publishing calendar.",
   detailed = "Lua library and command line: from a CSV of publish dates and titles, list the gaps between posts longer than a limit you set, the longest gap, and the ISO weeks (Monday start) with no post. Offline, no dependencies.",
   homepage = "https://www.onegtmlab.dev/glossary/content-marketing",
   license = "MIT"
}
dependencies = {
   "lua >= 5.3"
}
build = {
   type = "builtin",
   modules = {
      ["content_gap_finder"] = "content_gap_finder/init.lua"
   },
   install = {
      bin = { ["content-gap-finder"] = "bin/content-gap-finder" }
   }
}
