package = "keyword-gap-diff"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/keyword-gap-diff.git",
   tag = "v1.0.0"
}
description = {
   summary = "Show the keywords another list has that yours does not, ranked by volume.",
   detailed = "Lua library and command line: compare two CSV keyword lists (keyword and optional volume), count shared and unique keywords, and list the top keywords only the other list has with the total gap volume and its share. Offline, no dependencies.",
   homepage = "https://www.onegtmlab.dev/glossary/keyword-research",
   license = "MIT"
}
dependencies = {
   "lua >= 5.3"
}
build = {
   type = "builtin",
   modules = {
      ["keyword_gap_diff"] = "keyword_gap_diff/init.lua"
   },
   install = {
      bin = { ["keyword-gap-diff"] = "bin/keyword-gap-diff" }
   }
}
