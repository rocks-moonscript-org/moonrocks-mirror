package = "merge-survivor-picker"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/merge-survivor-picker.git",
   tag = "v1.0.0"
}
description = {
   summary = "Suggest which record to keep in each group of known duplicates.",
   detailed = "Lua library and command line: from a CSV of groups of records you already know are duplicates, suggest one survivor per group (most filled columns, then earliest created, then lowest record id) and list the columns that could be filled from the other records. It finds no duplicates and merges nothing. Offline, no dependencies.",
   homepage = "https://www.onegtmlab.dev/glossary/deduplication",
   license = "MIT"
}
dependencies = {
   "lua >= 5.3"
}
build = {
   type = "builtin",
   modules = {
      ["merge_survivor_picker"] = "merge_survivor_picker/init.lua"
   },
   install = {
      bin = { ["merge-survivor-picker"] = "bin/merge-survivor-picker" }
   }
}
