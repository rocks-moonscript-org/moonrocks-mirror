package = "groupstats"
version = "1.1.0-1"
source = { url = "git+https://github.com/poyeshsoftware/groupstats-lua.git", tag = "v1.1.0" }
description = {
  summary = "Rank groups by mean, variation and missing data in one pass over Lua records",
  detailed = [[Summarize a stream of numeric readings by group while counting missing values separately. Merge batches without retaining the original observations. Report groups in first-seen order, including groups with only missing readings.

For a delivery report, rank routes by mean duration after excluding routes with fewer than two completed deliveries. Use missing_rate to find routes with incomplete scans, even when every reading was missing. Ties keep input order. Choose a maximum group count to keep unexpected identifiers from exhausting memory.

Install with luarocks install groupstats. The project README includes a tested iterator example, expected output, a guide to sample and population variance and a recipe for merging partial results.]],
  homepage = "https://github.com/poyeshsoftware/groupstats-lua",
  license = "MIT"
}
dependencies = { "lua >= 5.1" }
build = { type = "builtin", modules = { groupstats = "groupstats.lua" } }
