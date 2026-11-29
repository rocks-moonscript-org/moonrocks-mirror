package = "leaderboard-rank-change"
version = "1.0.0-1"
source = {
   url = "git+https://github.com/jaizendra-netizen/leaderboard-rank-change.git",
   tag = "v1.0.0"
}
description = {
   summary = "Compare two columns of numbers per rep and show how the ranking moved.",
   detailed = "Lua library and command line: from a CSV of previous and current values per rep, rank both columns (equal values share a rank), then show places moved, change in value and percent, the biggest climber and faller and how many kept their rank. It only compares two columns of numbers. Offline, no dependencies.",
   homepage = "https://www.onegtmlab.dev/tool-directory/crm/copper",
   license = "MIT"
}
dependencies = {
   "lua >= 5.3"
}
build = {
   type = "builtin",
   modules = {
      ["leaderboard_rank_change"] = "leaderboard_rank_change/init.lua"
   },
   install = {
      bin = { ["leaderboard-rank-change"] = "bin/leaderboard-rank-change" }
   }
}
