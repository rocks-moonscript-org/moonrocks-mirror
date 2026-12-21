package = "groupstats"
version = "1.0.0-1"
source = { url = "git+https://github.com/poyeshsoftware/groupstats-lua.git", tag = "v1.0.0" }
description = {
  summary = "Single-pass grouped statistics with mergeable sample variance",
  detailed = [[Summarize a stream of numeric readings by group while counting missing values separately. Merge batches without retaining the original observations. Report groups in first-seen order, including groups with only missing readings.]],
  homepage = "https://github.com/poyeshsoftware/groupstats-lua",
  license = "MIT"
}
dependencies = { "lua >= 5.1" }
build = { type = "builtin", modules = { groupstats = "groupstats.lua" } }
